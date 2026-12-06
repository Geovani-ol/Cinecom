// Cliente HTTP del frontend. Todas las peticiones van a /api, que Vite
// redirige al servidor Express (ver vite.config.ts).
import type {
  Compra,
  Contenido,
  DatosTarjeta,
  DetalleContenido,
  EstadoCuenta,
  FiltroTipo,
  Orden,
  Plan,
  Suscripcion,
  Temporada,
} from './types'

const CLAVE_TOKEN = 'cinecom:token'

export function leerToken() {
  try {
    return localStorage.getItem(CLAVE_TOKEN)
  } catch {
    return null
  }
}

export function guardarToken(token: string | null) {
  try {
    if (token) localStorage.setItem(CLAVE_TOKEN, token)
    else localStorage.removeItem(CLAVE_TOKEN)
  } catch {
    // Sin LocalStorage la sesión dura mientras la pestaña esté abierta.
  }
}

export class ErrorApi extends Error {
  estado: number
  constructor(mensaje: string, estado: number) {
    super(mensaje)
    this.estado = estado
  }
}

async function pedir<T>(ruta: string, opciones: RequestInit = {}): Promise<T> {
  const token = leerToken()
  const encabezados = new Headers(opciones.headers)
  if (opciones.body) encabezados.set('Content-Type', 'application/json')
  if (token) encabezados.set('Authorization', `Bearer ${token}`)

  let respuesta: Response
  try {
    respuesta = await fetch(`/api${ruta}`, { ...opciones, headers: encabezados })
  } catch {
    throw new ErrorApi('No se pudo conectar con el servidor. ¿Está encendida la API?', 0)
  }

  if (respuesta.status === 204) return undefined as T
  const datos = await respuesta.json().catch(() => null)
  if (!respuesta.ok) {
    throw new ErrorApi(datos?.error ?? 'Ocurrió un error inesperado.', respuesta.status)
  }
  return datos as T
}

const json = (cuerpo: unknown) => JSON.stringify(cuerpo)

export const api = {
  // Catálogo
  contenidos: (filtros: { q?: string; tipo?: FiltroTipo; genero?: string; orden?: Orden } = {}) => {
    const parametros = new URLSearchParams()
    if (filtros.q) parametros.set('q', filtros.q)
    if (filtros.tipo && filtros.tipo !== 'todos') parametros.set('tipo', filtros.tipo)
    if (filtros.genero && filtros.genero !== 'Todos') parametros.set('genero', filtros.genero)
    if (filtros.orden) parametros.set('orden', filtros.orden)
    const consulta = parametros.toString()
    return pedir<Contenido[]>(`/contenidos${consulta ? `?${consulta}` : ''}`)
  },
  detalle: (id: number) => pedir<DetalleContenido>(`/contenidos/${id}`),
  temporadas: (id: number) => pedir<Temporada[]>(`/contenidos/${id}/temporadas`),
  generos: () => pedir<Array<{ nombre: string; cantidad: number }>>('/generos'),
  planes: () => pedir<Plan[]>('/planes'),

  // Sesión
  registro: (nombre: string, email: string, password: string) =>
    pedir<EstadoCuenta & { token: string }>('/auth/registro', {
      method: 'POST',
      body: json({ nombre, email, password }),
    }),
  login: (email: string, password: string) =>
    pedir<EstadoCuenta & { token: string }>('/auth/login', { method: 'POST', body: json({ email, password }) }),
  perfil: () => pedir<EstadoCuenta>('/auth/perfil'),

  // Favoritos
  agregarFavorito: (contenidoId: number) =>
    pedir<{ ok: true }>('/favoritos', { method: 'POST', body: json({ contenidoId }) }),
  quitarFavorito: (contenidoId: number) => pedir<void>(`/favoritos/${contenidoId}`, { method: 'DELETE' }),
  vaciarFavoritos: () => pedir<void>('/favoritos', { method: 'DELETE' }),

  // Compras simuladas
  comprarContenido: (contenidoId: number, tarjeta: DatosTarjeta) =>
    pedir<{ compra: Compra }>('/compras', {
      method: 'POST',
      body: json({ tipo: 'individual', contenidoId, tarjeta }),
    }),
  comprarMembresia: (planId: string, tarjeta: DatosTarjeta) =>
    pedir<{ compra: Compra; suscripcion: Suscripcion }>('/compras', {
      method: 'POST',
      body: json({ tipo: 'membresia', planId, tarjeta }),
    }),
  historial: () => pedir<Compra[]>('/compras'),
  cancelarSuscripcion: () => pedir<void>('/suscripcion', { method: 'DELETE' }),
}
