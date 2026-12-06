import jwt from 'jsonwebtoken'

const SECRETO = process.env.JWT_SECRET ?? 'cinecom-clave-de-desarrollo'
if (!process.env.JWT_SECRET) {
  console.warn('[auth] JWT_SECRET no está definido; se usa una clave de desarrollo.')
}

export function firmarToken(usuario) {
  return jwt.sign({ id: usuario.id, nombre: usuario.nombre }, SECRETO, { expiresIn: '7d' })
}

// Exige un token válido en el encabezado Authorization: Bearer <token>.
// El id del usuario se toma SOLO del token; nunca de la URL ni del cuerpo,
// así nadie puede consultar la información privada de otra cuenta.
export function requiereSesion(req, res, next) {
  const encabezado = req.get('Authorization') ?? ''
  const [esquema, token] = encabezado.split(' ')
  if (esquema !== 'Bearer' || !token) {
    return res.status(401).json({ error: 'Debes iniciar sesión.' })
  }
  try {
    const datos = jwt.verify(token, SECRETO)
    req.usuario = { id: datos.id, nombre: datos.nombre }
    next()
  } catch {
    return res.status(401).json({ error: 'Tu sesión expiró. Inicia sesión de nuevo.' })
  }
}
