import pg from 'pg'

// pg lee automáticamente PGHOST, PGPORT, PGUSER, PGPASSWORD y PGDATABASE del entorno.
// Los valores por defecto permiten arrancar con una instalación local estándar.
export const pool = new pg.Pool({
  host: process.env.PGHOST ?? 'localhost',
  port: Number(process.env.PGPORT ?? 5432),
  user: process.env.PGUSER ?? 'postgres',
  password: process.env.PGPASSWORD ?? 'postgres',
  database: process.env.PGDATABASE ?? 'cinecom',
  max: Number(process.env.PG_POOL_MAX ?? 10),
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
