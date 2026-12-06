import { Router } from 'express'
import { query } from '../db.js'

const router = Router()

// GET /api/generos  → géneros con la cantidad de títulos de cada uno (para el filtro)
router.get('/generos', async (_req, res) => {
  const { rows } = await query(
    `SELECT g.nombre, COUNT(cg.contenido_id)::int AS cantidad
       FROM generos g
       LEFT JOIN contenido_generos cg ON cg.genero_id = g.id
      GROUP BY g.id
      ORDER BY cantidad DESC, g.nombre`,
  )
  res.json(rows)
})

// GET /api/planes  → planes de membresía disponibles
router.get('/planes', async (_req, res) => {
  const { rows } = await query(
    `SELECT id, nombre, precio::float AS precio, periodo, duracion_dias AS "duracionDias", descripcion
       FROM planes ORDER BY precio`,
  )
  res.json(rows)
})

export default router
