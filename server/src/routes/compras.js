import { Router } from 'express'
import { query, transaccion } from '../db.js'
import { requiereSesion } from '../middleware/auth.js'
import * as validar from '../validacion.js'
import { suscripcionActiva } from '../cuenta.js'

const router = Router()

// GET /api/compras  → historial de compras del usuario de la sesión (nunca de otro)
router.get('/compras', requiereSesion, async (req, res) => {
  const { rows } = await query(
    `SELECT co.id, co.tipo, co.monto::float AS monto, co.tarjeta_ultimos4 AS "tarjetaUltimos4", co.fecha,
            c.id AS "contenidoId", c.titulo, c.poster, c.tipo AS "tipoContenido",
            p.id AS "planId", p.nombre AS plan,
            s.fin AS "vigenteHasta", s.estado AS "estadoSuscripcion"
       FROM compras co
       LEFT JOIN contenidos c    ON c.id = co.contenido_id
       LEFT JOIN planes p        ON p.id = co.plan_id
       LEFT JOIN suscripciones s ON s.compra_id = co.id
      WHERE co.usuario_id = $1
      ORDER BY co.fecha DESC, co.id DESC`,
    [req.usuario.id],
  )
  res.json(rows)
})

// POST /api/compras
//   { tipo: 'individual', contenidoId, tarjeta: { nombre, numero, vencimiento, cvv } }
//   { tipo: 'membresia',  planId: 'mensual' | 'anual', tarjeta: {...} }
// El pago es simulado: se valida la tarjeta y solo se guardan sus últimos 4 dígitos.
router.post('/compras', requiereSesion, async (req, res) => {
  const { ultimos4 } = validar.tarjeta(req.body?.tarjeta)
  const usuarioId = req.usuario.id

  if (req.body?.tipo === 'individual') {
    const contenidoId = validar.enteroPositivo(req.body.contenidoId, 'contenidoId')
    const { rows } = await query('SELECT id, titulo, precio FROM contenidos WHERE id = $1', [contenidoId])
    const contenido = rows[0]
    if (!contenido) return res.status(404).json({ error: 'El título no existe.' })

    const yaComprado = await query(
      `SELECT 1 FROM compras WHERE usuario_id = $1 AND contenido_id = $2 AND tipo = 'individual'`,
      [usuarioId, contenidoId],
    )
    if (yaComprado.rowCount > 0) return res.status(409).json({ error: `Ya compraste “${contenido.titulo}”.` })

    // El precio se toma de la base de datos, no del cliente.
    const compra = await query(
      `INSERT INTO compras (usuario_id, tipo, contenido_id, monto, tarjeta_ultimos4)
       VALUES ($1, 'individual', $2, $3, $4)
       RETURNING id, tipo, monto::float AS monto, fecha`,
      [usuarioId, contenidoId, contenido.precio, ultimos4],
    )
    return res.status(201).json({ compra: compra.rows[0] })
  }

  if (req.body?.tipo === 'membresia') {
    const planId = validar.texto(req.body.planId, 'planId', { max: 20 })
    const { rows } = await query('SELECT id, precio, duracion_dias FROM planes WHERE id = $1', [planId])
    const plan = rows[0]
    if (!plan) return res.status(404).json({ error: 'El plan no existe.' })

    const resultado = await transaccion(async (cliente) => {
      const vigente = await suscripcionActiva(usuarioId, cliente)
      if (vigente) return null

      // Suscripciones antiguas que ya vencieron dejan de estar "activas".
      await cliente.query(
        `UPDATE suscripciones SET estado = 'cancelada'
          WHERE usuario_id = $1 AND estado = 'activa' AND fin <= NOW()`,
        [usuarioId],
      )
      const compra = await cliente.query(
        `INSERT INTO compras (usuario_id, tipo, plan_id, monto, tarjeta_ultimos4)
         VALUES ($1, 'membresia', $2, $3, $4)
         RETURNING id, tipo, monto::float AS monto, fecha`,
        [usuarioId, plan.id, plan.precio, ultimos4],
      )
      await cliente.query(
        `INSERT INTO suscripciones (usuario_id, plan_id, compra_id, fin)
         VALUES ($1, $2, $3, NOW() + make_interval(days => $4))`,
        [usuarioId, plan.id, compra.rows[0].id, plan.duracion_dias],
      )
      return compra.rows[0]
    })

    if (!resultado) return res.status(409).json({ error: 'Ya tienes una membresía activa.' })
    return res.status(201).json({ compra: resultado, suscripcion: await suscripcionActiva(usuarioId) })
  }

  res.status(400).json({ error: 'El tipo de compra debe ser "individual" o "membresia".' })
})

// GET /api/suscripcion  → membresía vigente del usuario (o null)
router.get('/suscripcion', requiereSesion, async (req, res) => {
  res.json(await suscripcionActiva(req.usuario.id))
})

// DELETE /api/suscripcion  → cancela la membresía vigente del usuario
router.delete('/suscripcion', requiereSesion, async (req, res) => {
  const { rowCount } = await query(
    `UPDATE suscripciones SET estado = 'cancelada'
      WHERE usuario_id = $1 AND estado = 'activa'`,
    [req.usuario.id],
  )
  if (rowCount === 0) return res.status(404).json({ error: 'No tienes una membresía activa.' })
  res.status(204).end()
})

export default router
