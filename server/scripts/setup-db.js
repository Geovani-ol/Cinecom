// Crea las tablas de Cinecom y carga los datos iniciales usando los mismos
// archivos SQL de la carpeta database/. Alternativa a ejecutar psql a mano.
//   npm run db:setup
//
// - En local (PGHOST, PGUSER, ...): borra y vuelve a crear la base "cinecom".
// - En la nube (DATABASE_URL, p. ej. Neon): la base ya existe, así que solo
//   borra las tablas de Cinecom y las vuelve a crear dentro de ella.
import { readFile } from 'node:fs/promises'
import pg from 'pg'
import { configuracionConexion } from '../src/db.js'

const schema = await readFile(new URL('../../database/schema.sql', import.meta.url), 'utf8')
const seed = await readFile(new URL('../../database/seed.sql', import.meta.url), 'utf8')
// En schema.sql, lo que va después de "-- @tablas" es la creación de tablas.
const tablas = schema.slice(schema.indexOf('-- @tablas'))

const conexion = configuracionConexion()

if (conexion.connectionString) {
  const cliente = new pg.Client(conexion)
  await cliente.connect()
  await cliente.query(`DROP TABLE IF EXISTS favoritos, suscripciones, compras, planes, episodios,
    temporadas, reparto, contenido_generos, contenidos, generos, usuarios CASCADE`)
  console.log('Tablas anteriores eliminadas (si existían).')
  await cargar(cliente)
} else {
  const baseDeDatos = conexion.database
  if (!/^[a-z_][a-z0-9_]*$/.test(baseDeDatos)) throw new Error('PGDATABASE no es un nombre válido.')

  const admin = new pg.Client({ ...conexion, database: 'postgres' })
  await admin.connect()
  await admin.query(`DROP DATABASE IF EXISTS ${baseDeDatos} WITH (FORCE)`)
  await admin.query(`CREATE DATABASE ${baseDeDatos} WITH ENCODING 'UTF8' TEMPLATE template0`)
  await admin.end()
  console.log(`Base de datos "${baseDeDatos}" creada.`)

  await cargar(new pg.Client(conexion), true)
}

async function cargar(cliente, conectar = false) {
  if (conectar) await cliente.connect()
  await cliente.query(tablas)
  console.log('Tablas creadas.')
  await cliente.query(seed)
  const { rows } = await cliente.query('SELECT COUNT(*)::int AS total FROM contenidos')
  console.log(`Datos iniciales cargados: ${rows[0].total} títulos.`)
  await cliente.end()
}
