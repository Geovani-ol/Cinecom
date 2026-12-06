// Tipos compartidos por el frontend. Los datos ya no viven en arreglos locales:
// llegan desde la API de Express, que los consulta en PostgreSQL.

export type Reparto = {
  nombre: string
  personaje: string
  foto: string
}

export type Contenido = {
  id: number
  slug: string
  titulo: string
  tituloOriginal: string
  tipo: 'pelicula' | 'serie'
  anio: number
  duracion: string
  temporadas?: number | null
  episodios?: number | null
  clasificacion: string
  puntuacion: number
  generos: string[]
  sinopsis: string
  poster: string
  backdrop: string
  trailer: string
  tagline: string
  director: string
  pais: string
  idioma: string
  audio: string
  calidad: string[]
  etiqueta: string
  destacado?: boolean
  precio: number
}

// Respuesta de GET /api/contenidos/:id
export type DetalleContenido = Contenido & {
  reparto: Reparto[]
  similares: Contenido[]
}

export type Episodio = {
  numero: number
  titulo: string
  duracion: number
  anio: string
}

export type Temporada = {
  numero: number
  anio: string
  episodios: Episodio[]
}

export type Vista = 'inicio' | 'catalogo' | 'favoritos' | 'suscripcion' | 'cuenta'

export type FiltroTipo = 'todos' | 'pelicula' | 'serie'

export type Orden = 'destacados' | 'puntuacion' | 'recientes' | 'az'

export type Usuario = {
  id: number
  nombre: string
  email: string
  creadoEn: string
}

// Membresía vigente que devuelve la API (tabla suscripciones + planes).
export type Suscripcion = {
  id: number
  planId: string
  plan: string
  precio: number
  periodo: string
  inicio: string
  fin: string
}

export type Plan = {
  id: string
  nombre: string
  precio: number
  periodo: string
  duracionDias: number
  descripcion: string
}

export type DatosTarjeta = {
  nombre: string
  numero: string
  vencimiento: string
  cvv: string
}

// Lo que se compra desde la página de pago: un título suelto o un plan.
export type OpcionCompra =
  | { tipo: 'individual'; contenido: Contenido }
  | { tipo: 'membresia'; plan: Pick<Plan, 'id' | 'nombre'> }

// Fila del historial (GET /api/compras)
export type Compra = {
  id: number
  tipo: 'individual' | 'membresia'
  monto: number
  tarjetaUltimos4: string
  fecha: string
  contenidoId: number | null
  titulo: string | null
  poster: string | null
  tipoContenido: 'pelicula' | 'serie' | null
  planId: string | null
  plan: string | null
  vigenteHasta: string | null
  estadoSuscripcion: 'activa' | 'cancelada' | null
}

export type EstadoCuenta = {
  usuario: Usuario
  suscripcion: Suscripcion | null
  comprados: number[]
  favoritos: number[]
}

export type EpisodioEnReproduccion = {
  temporada: number
  episodio: Episodio
}
