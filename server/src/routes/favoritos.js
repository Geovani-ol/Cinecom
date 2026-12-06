import { Router } from 'express'
import { query } from '../db.js'
import { requiereSesion } from '../middleware/auth.js'
import { enteroPositivo } from '../validacion.js'

const router = Router()
router.use(requiereSesion)

// GET /api/favoritos  → ids de los favoritos del usuario de la sesión
router.get('/', async (req, res) => {
  const { rows } = await query(
    'SELECT contenido_id AS id FROM favoritos WHERE usuario_id = $1 ORDER BY agregado_en DESC',
    [req.usuario.id],
  )
  res.json(rows.map((fila) => fila.id))
})

// POST /api/favoritos  { contenidoId }
router.post('/', async (req, res) => {
  const contenidoId = enteroPositivo(req.body?.contenidoId, 'contenidoId')
  const existe = await query('SELECT 1 FROM contenidos WHERE id = $1', [contenidoId])
  if (existe.rowCount === 0) return res.status(404).json({ error: 'El título no existe.' })

  await query(
    `INSERT INTO favoritos (usuario_id, contenido_id) VALUES ($1, $2)
     ON CONFLICT (usuario_id, contenido_id) DO NOTHING`,
    [req.usuario.id, contenidoId],
  )
  res.status(201).json({ ok: true })
})

// DELETE /api/favoritos/:contenidoId
router.delete('/:contenidoId', async (req, res) => {
  const contenidoId = enteroPositivo(req.params.contenidoId, 'contenidoId')
  await query('DELETE FROM favoritos WHERE usuario_id = $1 AND contenido_id = $2', [req.usuario.id, contenidoId])
  res.status(204).end()
})

// DELETE /api/favoritos  → vacía la lista del usuario
router.delete('/', async (req, res) => {
  await query('DELETE FROM favoritos WHERE usuario_id = $1', [req.usuario.id])
  res.status(204).end()
})

export default router
