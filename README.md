# Cinecom 🎬

Catálogo interactivo de películas y series desarrollado con **React + TypeScript + Vite**. Es un proyecto académico que implementa componentes, estado, eventos, renderizado dinámico, búsqueda, filtros y una suscripción VIP simulada.

![Vista principal de Cinecom](docs/preview-home.jpg)

## Tecnología seleccionada

- **React 19** con componentes funcionales y hooks (`useState`, `useEffect`, `useRef`).
- **TypeScript** para tipar el catálogo y las props de los componentes.
- **Vite 8** como entorno de desarrollo y empaquetado.
- **CSS puro** con variables de diseño; no se usa una librería de componentes.
- **Node.js + Express 5** como backend con una API REST (`server/`).
- **PostgreSQL** como base de datos (`database/schema.sql` y `database/seed.sql`).
- **bcrypt** para el hash de contraseñas y **JWT** para la sesión.

> **Unidad 4:** el catálogo, los usuarios, los favoritos, las compras y las membresías ya no viven en arreglos locales ni en LocalStorage: el frontend los consulta con `fetch()` a la API de Express, que los lee y guarda en PostgreSQL. Las imágenes y tráilers siguen en `public/`.

## Requisitos

- Node.js 22 o superior (probado con Node 26).
- pnpm (recomendado) o npm.
- PostgreSQL 14 o superior en ejecución.

## Instalación y ejecución

```bash
# 1. Dependencias del frontend y del backend
pnpm install
pnpm --dir server install

# 2. Configurar la conexión (editar usuario/contraseña de PostgreSQL)
cp server/.env.example server/.env

# 3. Crear la base de datos "cinecom", sus tablas y los datos iniciales
pnpm db:setup
#    (alternativa con psql)
#    psql -U postgres -f database/schema.sql
#    psql -U postgres -d cinecom -f database/seed.sql

# 4. Terminal 1: API (http://localhost:3000)
pnpm api

# 5. Terminal 2: frontend (http://localhost:5173)
pnpm dev
```

Vite reenvía todas las peticiones `/api/*` al servidor Express (ver `vite.config.ts`).

### Rutas principales de la API

| Método | Ruta | Sesión | Descripción |
| ------ | ---- | :----: | ----------- |
| POST | `/api/auth/registro` | — | Crea una cuenta (contraseña con hash bcrypt) |
| POST | `/api/auth/login` | — | Inicia sesión y devuelve un token JWT |
| GET | `/api/auth/perfil` | ✔ | Usuario, membresía vigente, títulos comprados y favoritos |
| GET | `/api/contenidos?q=&tipo=&genero=&orden=` | — | Consulta, búsqueda y filtros del catálogo |
| GET | `/api/contenidos/:id` | — | Ficha completa con reparto y similares |
| GET | `/api/contenidos/:id/temporadas` | — | Temporadas y episodios de una serie |
| GET | `/api/generos` | — | Géneros con su número de títulos |
| GET | `/api/planes` | — | Planes de membresía (mensual y anual) |
| GET / POST / DELETE | `/api/favoritos[/:contenidoId]` | ✔ | Favoritos del usuario |
| POST | `/api/compras` | ✔ | Compra simulada individual o de membresía |
| GET | `/api/compras` | ✔ | Historial de compras del usuario |
| GET / DELETE | `/api/suscripcion` | ✔ | Consulta o cancela la membresía |

Los materiales de entrega (diagrama, script SQL e instrucciones) están en `entrega/`.

### Publicación en Vercel (opcional)

El frontend y la API se publican juntos: `api/index.js` expone la app de Express como función de Vercel y `vercel.json` redirige `/api/*` hacia ella.

1. En Vercel: **Storage → Create Database → Neon** y conéctala al proyecto (crea la variable `DATABASE_URL`).
2. En **Settings → Environment Variables** agrega `JWT_SECRET` con una cadena larga y aleatoria.
3. Carga las tablas en Neon desde tu computadora: pon la `DATABASE_URL` de Neon en `server/.env` y corre `pnpm db:setup`. Después quítala para volver a usar tu base local.
4. Haz `git push` (o **Redeploy** en Vercel).

## Funcionalidades

- **Catálogo de 24 títulos** (18 películas y 6 series) construido a partir de un arreglo de objetos tipado.
- **Tarjetas** con póster, título, año, duración o temporadas, puntuación y géneros.
- **Búsqueda por título** tolerante a mayúsculas y acentos.
- **Filtros** por tipo (película/serie) y por género, además de ordenamiento por destacados, puntuación, año o A–Z.
- **Ficha de detalle** con sinopsis, reparto (fotos y personajes), ficha técnica, calidad y títulos similares.
- **Series por temporadas y episodios**: el selector de temporadas siempre se puede abrir; sin VIP se muestra en modo vista previa con los episodios bloqueados, y con VIP se reproducen por episodio.
- **Favoritos**: se marcan y desmarcan desde cualquier tarjeta o desde el detalle. La sección “Mis favoritos” muestra estadísticas, filtros y recomendaciones.
- **Tráilers locales**: cada título reproduce su tráiler descargado en formato MP4 dentro de un reproductor modal.
- **Suscripción VIP simulada**: tres planes, formulario de pago con validación y activación inmediata. Los planes habilitan el reproductor de “película completa” simulado.
- **Reproductor de demostración**: barra de progreso, pausa, ±10 segundos, silencio y pantalla completa. La reproducción es una simulación y está identificada como tal.
- **Cuentas de usuario**: registro, inicio de sesión y sección “Mi cuenta” con el historial de compras.
- **Compras simuladas**: compra individual de un título (acceso permanente) o membresía mensual/anual; se guardan en PostgreSQL.
- **Persistencia**: favoritos, compras y membresías se guardan en la base de datos de cada usuario; en el navegador solo se conserva el token de sesión (`cinecom:token`).
- **Diseño responsive** para escritorio, tablet y móvil, con menú móvil y buscador adaptado.
- **Accesibilidad básica**: navegación por teclado, cierre con `Escape`, etiquetas ARIA, foco visible y respeto a `prefers-reduced-motion`.

| Catálogo                                          | Ficha de detalle                              |
| ------------------------------------------------- | --------------------------------------------- |
| ![Catálogo de Cinecom](docs/preview-catalogo.jpg) | ![Ficha de detalle](docs/preview-detalle.jpg) |

| Suscripción VIP                     | Reproductor simulado                                                                   |
| ----------------------------------- | -------------------------------------------------------------------------------------- |
| ![Planes VIP](docs/preview-vip.jpg) | La reproducción completa es simulada y se identifica con el aviso “Modo demostración”. |

### Series con temporadas y episodios

![Selector de temporadas y episodios](docs/preview-temporadas.jpg)

Sin VIP el selector se abre en modo vista previa: se ven temporadas y episodios, pero las filas muestran un candado y no reproducen contenido.

![Vista previa de episodios sin VIP](docs/preview-temporadas-bloqueada.jpg)

## Estructura del proyecto

```text
Cinecom/
├── public/
│   ├── backdrops/       # Imágenes de fondo de cada título
│   ├── cast/            # Fotografías del reparto
│   ├── fonts/           # Playfair Display y Plus Jakarta Sans
│   ├── posters/         # Pósters en formato 2:3
│   └── trailers/         # Tráilers MP4 locales
├── src/
│   ├── components/
│   │   ├── Navbar.tsx        # Barra superior, búsqueda global y menú móvil
│   │   ├── Footer.tsx        # Pie de página y enlaces de navegación
│   │   ├── Tarjeta.tsx       # Tarjeta reutilizable de película/serie
│   │   ├── FilaContenido.tsx # Carrusel horizontal con flechas
│   │   ├── ModalDetalle.tsx  # Ficha completa con pestañas
│   │   ├── ModalTemporadas.tsx # Selector de temporadas y episodios
│   │   ├── ModalTrailer.tsx  # Reproductor del tráiler
│   │   ├── Reproductor.tsx   # Reproductor VIP simulado
│   │   ├── Toast.tsx         # Notificaciones breves
│   │   ├── Logo.tsx
│   │   └── Icono.tsx         # Iconos SVG propios
│   ├── pages/
│   │   ├── Inicio.tsx        # Hero, top 10, géneros y recomendaciones
│   │   ├── Catalogo.tsx      # Búsqueda, filtros, orden y cuadrícula
│   │   ├── Favoritos.tsx     # Colección personal y estado vacío
│   │   ├── Suscripcion.tsx   # Planes, compra individual, pago simulado y FAQ
│   │   └── Cuenta.tsx        # Login, registro e historial de compras
│   ├── api.ts                # Cliente fetch() hacia la API
│   ├── App.tsx               # Estado principal y navegación entre vistas
│   ├── types.ts              # Tipos de vista, filtros, planes y suscripción
│   ├── utils.ts              # Búsqueda, fechas, duración y formateadores
│   ├── App.css               # Estilos de todos los componentes
│   └── index.css             # Fuentes, variables y estilos base
├── server/                   # Backend Node.js + Express
│   ├── src/index.js          # Servidor, rutas y manejo de errores
│   ├── src/db.js             # Pool de conexiones a PostgreSQL (pg)
│   ├── src/routes/           # auth, contenidos, catalogo, favoritos, compras
│   ├── src/middleware/auth.js# Verificación del token JWT
│   └── scripts/setup-db.js   # Crea la BD y carga los datos
├── database/
│   ├── schema.sql            # Creación de la base de datos y tablas
│   └── seed.sql              # Catálogo, reparto, temporadas y planes
├── entrega/                  # Diagrama, script SQL e instrucciones (Teams)
├── docs/                     # Capturas para este README
├── T3Proyecto.pdf            # Enunciado del proyecto
└── README.md
```

## Cómo se comunican los componentes

`App.tsx` concentra el estado principal: vista actual, búsqueda, filtros, favoritos, suscripción y modales abiertos. Ese estado se pasa a las páginas y componentes mediante **props** y funciones de retorno (`onAbrir`, `onFavorito`, `onTrailer`, `onVerContenido`). Así se evita introducir una librería de estado externa y se mantiene un nivel intermedio de complejidad.

- **Catálogo** se obtiene de `GET /api/contenidos` (tabla `contenidos`); el tipo `Contenido` está en `src/types.ts`.
- **Tarjeta** recibe un objeto `Contenido` y avisa cuando se abre o cuando cambia su corazón.
- **ModalDetalle** recibe el título seleccionado y pide su reparto y similares a `GET /api/contenidos/:id`.
- **ModalTemporadas** recibe una serie y muestra sus temporadas y episodios; al elegir uno llama a `onReproducir(episodio, temporada)`.
- **Suscripcion** maneja el plan elegido y el formulario de pago. Al confirmar llama a `onComprar(opcion, tarjeta)`, que hace `POST /api/compras`.
- **Reproductor** recibe el título, la suscripción y, si es una serie, el episodio elegido; calcula la duración del episodio y simula el avance con `setInterval`.

La navegación entre Inicio, Catálogo, Favoritos y VIP se hace con un estado `vista` en `App`, sin React Router. Es una decisión intencional para mantener el proyecto en un nivel intermedio y concentrar el aprendizaje en componentes, props, estado y eventos.

## Cómo probar el flujo completo

1. Pulsa el icono de usuario (arriba a la derecha) y **regístrate**.
2. Entra a **Explorar**, escribe `dragon` en el buscador y prueba los filtros por tipo y **género**.
3. Abre una tarjeta y revisa **Sinopsis**, **Reparto** y **Títulos similares**; marca favoritos con el corazón.
4. Pulsa **Desbloquear** en una película: puedes **comprarla sola** o elegir un plan **mensual/anual**.
5. Usa la tarjeta de prueba `4242 4242 4242 4242`, vencimiento `12/30` y CVV `123`.
6. Abre **Mi cuenta** para ver el **historial de compras**.
7. Recarga la página o inicia sesión en otro navegador: favoritos, compras y membresía se recuperan de PostgreSQL.

## Recursos y aviso académico

- Pósters y backdrops: imágenes públicas de **The Movie Database (TMDB)**, descargadas localmente para la demostración.
- Tráilers: videos de YouTube descargados en baja resolución para que funcionen sin conexión durante la presentación.
- Los derechos de las películas, series, pósters y tráilers pertenecen a sus respectivos distribuidores.
- **Cinecom no es un servicio real de streaming.** El pago y la reproducción VIP son simulaciones académicas; no se realizan cobros ni se distribuye contenido completo.
