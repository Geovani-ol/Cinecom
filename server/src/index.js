// Arranque local del servidor (pnpm api). En Vercel se usa api/index.js,
// que importa la misma app sin llamar a listen().
import app from './app.js'

const PUERTO = Number(process.env.PORT ?? 3000)

app.listen(PUERTO, () => {
  console.log(`API de Cinecom escuchando en http://localhost:${PUERTO}`)
})
