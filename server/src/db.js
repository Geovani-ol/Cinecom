import pg from 'pg'

// Dos formas de configurar la conexión:
//  - En la nube (Vercel + Neon): una sola variable DATABASE_URL (o POSTGRES_URL),
//    por ejemplo postgres://usuario:clave@host/neondb?sslmode=require
//  - En local: PGHOST, PGPORT, PGUSER, PGPASSWORD y PGDATABASE.
export function configuracionConexion() {
  const url = process.env.DATABASE_URL ?? process.env.POSTGRES_URL
  if (url) {
    // Los servicios en la nube exigen conexión cifrada (SSL).
    const esLocal = /@(localhost|127\.0\.0\.1)[:/]/.test(url)
    return { connectionString: url, ssl: esLocal ? false : { rejectUnauthorized: true } }
  }
  return {
    host: process.env.PGHOST ?? 'localhost',
    port: Number(process.env.PGPORT ?? 5432),
    user: process.env.PGUSER ?? 'postgres',
    password: process.env.PGPASSWORD ?? 'postgres',
    database: process.env.PGDATABASE ?? 'cinecom',
  }
}

export const pool = new pg.Pool({
  ...configuracionConexion(),
  // En Vercel cada función vive poco tiempo: bastan pocas conexiones.
  max: Number(process.env.PG_POOL_MAX ?? (process.env.VERCEL ? 3 : 10)),
})

// Todas las consultas usan parámetros ($1, $2, ...) para evitar inyección SQL.
export function query(texto, parametros = []) {
  return pool.query(texto, parametros)
}

// Ejecuta varias consultas dentro de una misma transacción.
export async function transaccion(trabajo) {
  const cliente = await pool.connect()
  try {
    await cliente.query('BEGIN')
    const resultado = await trabajo(cliente)
    await cliente.query('COMMIT')
    return resultado
  } catch (error) {
    await cliente.query('ROLLBACK')
    throw error
  } finally {
    cliente.release()
  }
}
