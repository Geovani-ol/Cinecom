// Función serverless de Vercel: expone la misma app de Express que se usa en local.
// vercel.json redirige todas las rutas /api/* a esta función.
import app from '../server/src/app.js'

export default app
