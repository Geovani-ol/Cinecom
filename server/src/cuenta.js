import { query } from './db.js'

// Suscripción vigente del usuario (activa y sin vencer) o null.
export async function suscripcionActiva(usuarioId, cliente = { query }) {
  const { rows } = await cliente.query(
    `SELECT s.id, s.plan_id AS "planId", p.nombre AS plan, p.precio::float AS precio,
            p.periodo, s.inicio, s.fin
       FROM suscripciones s
       JOIN planes p ON p.id = s.plan_id
      WHERE s.usuario_id = $1 AND s.estado = 'activa' AND s.fin > NOW()
      LIMIT 1`,
    [usuarioId],
  )
  return rows[0] ?? null
}

// Estado que el frontend necesita tras iniciar sesión.
export async function estadoDeCuenta(usuarioId) {
  const [suscripcion, comprados, favoritos] = await Promise.all([
    suscripcionActiva(usuarioId),
    query(
      `SELECT contenido_id AS id FROM compras
        WHERE usuario_id = $1 AND tipo = 'individual'`,
      [usuarioId],
    ),
    query(
      'SELECT contenido_id AS id FROM favoritos WHERE usuario_id = $1 ORDER BY agregado_en DESC',
      [usuarioId],
    ),
  ])
  return {
    suscripcion,
    comprados: comprados.rows.map((fila) => fila.id),
    favoritos: favoritos.rows.map((fila) => fila.id),
  }
}
