import express from 'express'
import cors from 'cors'
import { pool } from './db.js'
import { ErrorValidacion } from './validacion.js'
import authRoutes from './routes/auth.js'
import contenidosRoutes from './routes/contenidos.js'
import catalogoRoutes from './routes/catalogo.js'
import favoritosRoutes from './routes/favoritos.js'
import comprasRoutes from './routes/compras.js'

const app = express()
const PUERTO = Number(process.env.PORT ?? 3000)

app.use(cors({ origin: process.env.FRONTEND_URL ?? 'http://localhost:5173' }))
app.use(express.json({ limit: '20kb' }))

// Comprobación rápida de que el servidor y la base de datos responden.
app.get('/api/salud', async (_req, res) => {
  await pool.query('SELECT 1')
  res.json({ ok: true })
})

app.use('/api/auth', authRoutes)
app.use('/api/contenidos', contenidosRoutes)
app.use('/api', catalogoRoutes)            // /api/generos, /api/planes
app.use('/api/favoritos', favoritosRoutes)
app.use('/api', comprasRoutes)             // /api/compras, /api/suscripcion

app.use('/api', (_req, res) => res.status(404).json({ error: 'Ruta no encontrada.' }))

// Manejador central de errores (Express 5 captura también los errores de funciones async).
app.use((error, _req, res, _next) => {
  if (error instanceof ErrorValidacion) return res.status(error.estado).json({ error: error.message })
  if (error.type === 'entity.parse.failed') return res.status(400).json({ error: 'El cuerpo de la petición no es JSON válido.' })
  if (error.code === '23505') return res.status(409).json({ error: 'El registro ya existe.' })
  console.error(error)
  res.status(500).json({ error: 'Ocurrió un error en el servidor.' })
})

app.listen(PUERTO, () => {
  console.log(`API de Cinecom escuchando en http://localhost:${PUERTO}`)
})
