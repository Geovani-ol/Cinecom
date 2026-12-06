import { Router } from 'express'
import bcrypt from 'bcryptjs'
import { query } from '../db.js'
import { firmarToken, requiereSesion } from '../middleware/auth.js'
import * as validar from '../validacion.js'
import { estadoDeCuenta } from '../cuenta.js'

const router = Router()

// POST /api/auth/registro  { nombre, email, password }
router.post('/registro', async (req, res) => {
  const nombre = validar.texto(req.body?.nombre, 'nombre', { min: 2, max: 80 })
  const email = validar.email(req.body?.email)
  const password = validar.password(req.body?.password)

  const existe = await query('SELECT 1 FROM usuarios WHERE email = $1', [email])
  if (existe.rowCount > 0) {
    return res.status(409).json({ error: 'Ya existe una cuenta con ese correo.' })
  }

  const hash = await bcrypt.hash(password, 10)
  const { rows } = await query(
    `INSERT INTO usuarios (nombre, email, password_hash)
     VALUES ($1, $2, $3)
     RETURNING id, nombre, email, creado_en AS "creadoEn"`,
    [nombre, email, hash],
  )
  const usuario = rows[0]
  res.status(201).json({ token: firmarToken(usuario), usuario, ...(await estadoDeCuenta(usuario.id)) })
})

// POST /api/auth/login  { email, password }
router.post('/login', async (req, res) => {
  const email = validar.email(req.body?.email)
  if (typeof req.body?.password !== 'string' || !req.body.password) {
    return res.status(400).json({ error: 'Escribe tu contraseña.' })
  }

  const { rows } = await query(
    'SELECT id, nombre, email, password_hash, creado_en AS "creadoEn" FROM usuarios WHERE email = $1',
    [email],
  )
  const encontrado = rows[0]
  const coincide = encontrado && (await bcrypt.compare(req.body.password, encontrado.password_hash))
  if (!coincide) {
    // Mismo mensaje para correo o contraseña incorrectos: no revelamos qué cuentas existen.
    return res.status(401).json({ error: 'Correo o contraseña incorrectos.' })
  }

  const { password_hash: _omitido, ...usuario } = encontrado
  res.json({ token: firmarToken(usuario), usuario, ...(await estadoDeCuenta(usuario.id)) })
})

// GET /api/auth/perfil  → datos del usuario de la sesión, su suscripción y sus títulos comprados
router.get('/perfil', requiereSesion, async (req, res) => {
  const { rows } = await query(
    'SELECT id, nombre, email, creado_en AS "creadoEn" FROM usuarios WHERE id = $1',
    [req.usuario.id],
  )
  if (!rows[0]) return res.status(401).json({ error: 'La cuenta ya no existe.' })
  res.json({ usuario: rows[0], ...(await estadoDeCuenta(req.usuario.id)) })
})

export default router
