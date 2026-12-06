// Crea la base de datos "cinecom", sus tablas y los datos iniciales usando los
// mismos archivos SQL de la carpeta database/. Alternativa a ejecutar psql a mano.
//   npm run db:setup
import { readFile } from 'node:fs/promises'
import pg from 'pg'

const conexion = {
  host: process.env.PGHOST ?? 'localhost',
  port: Number(process.env.PGPORT ?? 5432),
  user: process.env.PGUSER ?? 'postgres',
  password: process.env.PGPASSWORD ?? 'postgres',
}
const baseDeDatos = process.env.PGDATABASE ?? 'cinecom'
if (!/^[a-z_][a-z0-9_]*$/.test(baseDeDatos)) throw new Error('PGDATABASE no es un nombre válido.')

const schema = await readFile(new URL('../../database/schema.sql', import.meta.url), 'utf8')
const seed = await readFile(new URL('../../database/seed.sql', import.meta.url), 'utf8')
// En schema.sql, lo que va después de "-- @tablas" es la creación de tablas.
const tablas = schema.slice(schema.indexOf('-- @tablas'))

const admin = new pg.Client({ ...conexion, database: 'postgres' })
await admin.connect()
await admin.query(`DROP DATABASE IF EXISTS ${baseDeDatos} WITH (FORCE)`)
await admin.query(`CREATE DATABASE ${baseDeDatos} WITH ENCODING 'UTF8' TEMPLATE template0`)
await admin.end()
console.log(`Base de datos "${baseDeDatos}" creada.`)

const cliente = new pg.Client({ ...conexion, database: baseDeDatos })
await cliente.connect()
await cliente.query(tablas)
console.log('Tablas creadas.')
await cliente.query(seed)
const { rows } = await cliente.query('SELECT COUNT(*)::int AS total FROM contenidos')
console.log(`Datos iniciales cargados: ${rows[0].total} títulos.`)
await cliente.end()
