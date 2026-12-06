import { Router } from 'express'
import { query } from '../db.js'
import { enteroPositivo } from '../validacion.js'

const router = Router()

// Columnas que se envían al frontend, con los nombres que usa React (camelCase).
const COLUMNAS = `
  c.id, c.slug, c.titulo, c.titulo_original AS "tituloOriginal", c.tipo, c.anio, c.duracion,
  c.temporadas, c.episodios, c.clasificacion, c.puntuacion::float AS puntuacion, c.sinopsis,
  c.tagline, c.director, c.pais, c.idioma, c.audio, c.calidad, c.etiqueta, c.poster,
  c.backdrop, c.trailer, c.destacado, c.precio::float AS precio,
  COALESCE((
    SELECT array_agg(g.nombre ORDER BY g.nombre)
      FROM contenido_generos cg JOIN generos g ON g.id = cg.genero_id
     WHERE cg.contenido_id = c.id
  ), '{}') AS generos`

const ORDENES = {
  destacados: 'c.destacado DESC, CASE WHEN c.destacado THEN c.orden END ASC, c.puntuacion DESC, c.titulo',
  puntuacion: 'c.puntuacion DESC, c.titulo',
  recientes: 'c.anio DESC, c.titulo',
  az: 'c.titulo ASC',
}

// Quita acentos para que "accion" encuentre "Acción". Se aplica igual en SQL y en JS.
const CON_ACENTO = 'áàäâéèëêíìïîóòöôúùüûñ'
const SIN_ACENTO = 'aaaaeeeeiiiioooouuuun'
const sinAcentos = (columna) => `translate(lower(${columna}), '${CON_ACENTO}', '${SIN_ACENTO}')`
const normalizar = (texto) =>
  texto.toLowerCase().normalize('NFD').replace(/[̀-ͯ]/g, '').trim()

// GET /api/contenidos?q=texto&tipo=pelicula|serie&genero=Drama&orden=destacados|puntuacion|recientes|az
router.get('/', async (req, res) => {
  const condiciones = []
  const parametros = []

  const q = typeof req.query.q === 'string' ? normalizar(req.query.q).slice(0, 100) : ''
  if (q) {
    parametros.push(`%${q}%`)
    condiciones.push(`(${sinAcentos('c.titulo')} LIKE $${parametros.length}
                     OR ${sinAcentos('c.titulo_original')} LIKE $${parametros.length})`)
  }

  const tipo = req.query.tipo
  if (tipo === 'pelicula' || tipo === 'serie') {
    parametros.push(tipo)
    condiciones.push(`c.tipo = $${parametros.length}`)
  }

  const genero = typeof req.query.genero === 'string' ? req.query.genero.trim() : ''
  if (genero && genero !== 'Todos') {
    parametros.push(genero)
    condiciones.push(`EXISTS (
      SELECT 1 FROM contenido_generos cg JOIN generos g ON g.id = cg.genero_id
       WHERE cg.contenido_id = c.id AND g.nombre = $${parametros.length})`)
  }

  // El orden solo puede ser uno de la lista blanca: nunca se concatena texto del usuario.
  const orden = ORDENES[req.query.orden] ?? ORDENES.destacados
  const donde = condiciones.length ? `WHERE ${condiciones.join(' AND ')}` : ''

  const { rows } = await query(`SELECT ${COLUMNAS} FROM contenidos c ${donde} ORDER BY ${orden}`, parametros)
  res.json(rows)
})

// GET /api/contenidos/:id  → ficha completa con reparto y títulos similares
router.get('/:id', async (req, res) => {
  const id = enteroPositivo(req.params.id, 'id')
  const { rows } = await query(`SELECT ${COLUMNAS} FROM contenidos c WHERE c.id = $1`, [id])
  const contenido = rows[0]
  if (!contenido) return res.status(404).json({ error: 'El título no existe.' })

  const [reparto, similares] = await Promise.all([
    query(
      'SELECT nombre, personaje, foto FROM reparto WHERE contenido_id = $1 ORDER BY orden',
      [id],
    ),
    // Similares: comparten al menos un género, ordenados por géneros en común y puntuación.
    query(
      `SELECT ${COLUMNAS}
         FROM contenidos c
         JOIN (
           SELECT cg2.contenido_id, COUNT(*) AS comunes
             FROM contenido_generos cg1
             JOIN contenido_generos cg2 ON cg2.genero_id = cg1.genero_id
            WHERE cg1.contenido_id = $1 AND cg2.contenido_id <> $1
            GROUP BY cg2.contenido_id
         ) s ON s.contenido_id = c.id
        ORDER BY c.puntuacion DESC, s.comunes DESC
        LIMIT 4`,
      [id],
    ),
  ])

  res.json({ ...contenido, reparto: reparto.rows, similares: similares.rows })
})

// GET /api/contenidos/:id/temporadas  → temporadas con sus episodios
router.get('/:id/temporadas', async (req, res) => {
  const id = enteroPositivo(req.params.id, 'id')
  const { rows } = await query(
    `SELECT t.numero, t.anio::text AS anio,
            COALESCE(json_agg(json_build_object(
              'numero', e.numero, 'titulo', e.titulo,
              'duracion', e.duracion_min, 'anio', e.anio::text
            ) ORDER BY e.numero) FILTER (WHERE e.id IS NOT NULL), '[]') AS episodios
       FROM temporadas t
       LEFT JOIN episodios e ON e.temporada_id = t.id
      WHERE t.contenido_id = $1
      GROUP BY t.id
      ORDER BY t.numero`,
    [id],
  )
  res.json(rows)
})

export default router
