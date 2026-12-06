import { useEffect, useState } from 'react'
import './App.css'
import type {
  Contenido,
  DatosTarjeta,
  Episodio,
  EpisodioEnReproduccion,
  EstadoCuenta,
  FiltroTipo,
  OpcionCompra,
  Orden,
  Suscripcion,
  Usuario,
  Vista,
} from './types'
import { api, ErrorApi, guardarToken, leerToken } from './api'
import { Navbar } from './components/Navbar'
import { Footer } from './components/Footer'
import { ModalDetalle } from './components/ModalDetalle'
import { ModalTrailer } from './components/ModalTrailer'
import { ModalTemporadas } from './components/ModalTemporadas'
import { Reproductor } from './components/Reproductor'
import { Toast } from './components/Toast'
import { Inicio } from './pages/Inicio'
import { Catalogo } from './pages/Catalogo'
import { Favoritos } from './pages/Favoritos'
import { Suscripcion as PaginaSuscripcion } from './pages/Suscripcion'
import { Cuenta } from './pages/Cuenta'

function App() {
  // Catálogo obtenido de GET /api/contenidos (antes era un arreglo local).
  const [catalogo, setCatalogo] = useState<Contenido[]>([])
  const [errorCatalogo, setErrorCatalogo] = useState('')
  // Datos de la cuenta: vienen del backend y se guardan en PostgreSQL.
  const [usuario, setUsuario] = useState<Usuario | null>(null)
  const [comprados, setComprados] = useState<number[]>([])
  const [vista, setVista] = useState<Vista>('inicio')
  const [busqueda, setBusqueda] = useState('')
  const [filtroTipo, setFiltroTipo] = useState<FiltroTipo>('todos')
  const [filtroGenero, setFiltroGenero] = useState('Todos')
  const [orden, setOrden] = useState<Orden>('destacados')
  const [favoritos, setFavoritos] = useState<number[]>([])
  const [suscripcion, setSuscripcion] = useState<Suscripcion | null>(null)
  const [seleccionada, setSeleccionada] = useState<Contenido | null>(null)
  const [trailer, setTrailer] = useState<Contenido | null>(null)
  const [selectorSerie, setSelectorSerie] = useState<Contenido | null>(null)
  const [reproductor, setReproductor] = useState<Contenido | null>(null)
  const [episodioActual, setEpisodioActual] = useState<EpisodioEnReproduccion | null>(null)
  const [pendiente, setPendiente] = useState<Contenido | null>(null)
  const [mensaje, setMensaje] = useState('')
  const [menuAbierto, setMenuAbierto] = useState(false)

  const hayOverlay = Boolean(seleccionada || trailer || selectorSerie || reproductor)

  const aplicarCuenta = (estado: EstadoCuenta) => {
    setUsuario(estado.usuario)
    setSuscripcion(estado.suscripcion)
    setComprados(estado.comprados)
    setFavoritos(estado.favoritos)
  }

  const cerrarSesion = (aviso = 'Cerraste sesión') => {
    guardarToken(null)
    setUsuario(null)
    setSuscripcion(null)
    setComprados([])
    setFavoritos([])
    setMensaje(aviso)
  }

  // Al abrir la app: cargar el catálogo y, si hay un token guardado, recuperar la sesión.
  useEffect(() => {
    api.contenidos()
      .then(setCatalogo)
      .catch((causa: Error) => setErrorCatalogo(causa.message))

    if (leerToken()) {
      api.perfil()
        .then(aplicarCuenta)
        .catch(() => guardarToken(null))
    }
  }, [])

  useEffect(() => {
    window.scrollTo({ top: 0, behavior: 'smooth' })
  }, [vista])

  useEffect(() => {
    document.body.style.overflow = hayOverlay ? 'hidden' : ''
    return () => {
      document.body.style.overflow = ''
    }
  }, [hayOverlay])

  useEffect(() => {
    if (!mensaje) return
    const temporizador = window.setTimeout(() => setMensaje(''), 3400)
    return () => window.clearTimeout(temporizador)
  }, [mensaje])

  useEffect(() => {
    const alPresionar = (event: KeyboardEvent) => {
      if (event.key !== 'Escape') return
      if (trailer) setTrailer(null)
      else if (reproductor) {
        setReproductor(null)
        setEpisodioActual(null)
      } else if (selectorSerie) setSelectorSerie(null)
      else if (seleccionada) setSeleccionada(null)
      else if (menuAbierto) setMenuAbierto(false)
    }
    document.addEventListener('keydown', alPresionar)
    return () => document.removeEventListener('keydown', alPresionar)
  }, [trailer, reproductor, selectorSerie, seleccionada, menuAbierto])

  const navegar = (nuevaVista: Vista) => {
    if (nuevaVista !== 'suscripcion') setPendiente(null)
    setVista(nuevaVista)
    setMenuAbierto(false)
  }

  const abrirCatalogo = (tipo: FiltroTipo = 'todos') => {
    setFiltroTipo(tipo)
    setFiltroGenero('Todos')
    setBusqueda('')
    setOrden('destacados')
    navegar('catalogo')
  }

  const buscar = (texto: string) => {
    setBusqueda(texto)
    if (vista !== 'catalogo') {
      setFiltroTipo('todos')
      setFiltroGenero('Todos')
      setOrden('destacados')
      setVista('catalogo')
      setMenuAbierto(false)
      setPendiente(null)
    }
  }

  const filtrarPorGenero = (genero: string) => {
    setFiltroGenero(genero)
    setFiltroTipo('todos')
    setBusqueda('')
    setOrden('destacados')
    navegar('catalogo')
  }

  const limpiarFiltros = () => {
    setBusqueda('')
    setFiltroTipo('todos')
    setFiltroGenero('Todos')
    setOrden('destacados')
  }

  // Si el token expiró, se cierra la sesión y se pide iniciarla de nuevo.
  const manejarError = (causa: unknown) => {
    if (causa instanceof ErrorApi && causa.estado === 401) {
      cerrarSesion('Tu sesión expiró. Inicia sesión de nuevo.')
      navegar('cuenta')
      return causa.message
    }
    const texto = causa instanceof Error ? causa.message : 'Ocurrió un error inesperado.'
    setMensaje(texto)
    return texto
  }

  const pedirSesion = (texto: string) => {
    setSeleccionada(null)
    setSelectorSerie(null)
    setMensaje(texto)
    navegar('cuenta')
  }

  const alternarFavorito = async (contenido: Contenido) => {
    if (!usuario) {
      pedirSesion('Inicia sesión para guardar tus favoritos')
      return
    }
    const yaEsFavorito = favoritos.includes(contenido.id)
    const anterior = favoritos
    // Actualización optimista: se refleja al instante y se revierte si la API falla.
    setFavoritos((lista) =>
      yaEsFavorito ? lista.filter((id) => id !== contenido.id) : [contenido.id, ...lista],
    )
    try {
      if (yaEsFavorito) await api.quitarFavorito(contenido.id)
      else await api.agregarFavorito(contenido.id)
      setMensaje(yaEsFavorito
        ? `“${contenido.titulo}” se quitó de tus favoritos`
        : `“${contenido.titulo}” se agregó a tus favoritos`)
    } catch (causa) {
      setFavoritos(anterior)
      manejarError(causa)
    }
  }

  const limpiarFavoritos = async () => {
    try {
      await api.vaciarFavoritos()
      setFavoritos([])
      setMensaje('Tu lista de favoritos quedó vacía')
    } catch (causa) {
      manejarError(causa)
    }
  }

  // Un título se puede reproducir con membresía VIP vigente o si se compró por separado.
  const puedeVer = (contenido: Contenido) => Boolean(suscripcion) || comprados.includes(contenido.id)

  const iniciarSesion = async (email: string, password: string) => {
    try {
      const respuesta = await api.login(email, password)
      guardarToken(respuesta.token)
      aplicarCuenta(respuesta)
      setMensaje(`¡Hola de nuevo, ${respuesta.usuario.nombre.split(' ')[0]}!`)
      navegar(pendiente ? 'suscripcion' : 'inicio')
      return null
    } catch (causa) {
      return causa instanceof Error ? causa.message : 'No se pudo iniciar sesión.'
    }
  }

  const registrarse = async (nombre: string, email: string, password: string) => {
    try {
      const respuesta = await api.registro(nombre, email, password)
      guardarToken(respuesta.token)
      aplicarCuenta(respuesta)
      setMensaje(`¡Bienvenido a Cinecom, ${respuesta.usuario.nombre.split(' ')[0]}!`)
      navegar(pendiente ? 'suscripcion' : 'inicio')
      return null
    } catch (causa) {
      return causa instanceof Error ? causa.message : 'No se pudo crear la cuenta.'
    }
  }

  const compartir = (contenido: Contenido) => {
    const texto = `${contenido.titulo} (${contenido.anio}) en Cinecom`
    if (navigator.share) {
      navigator.share({ title: contenido.titulo, text: texto, url: window.location.href }).catch(() => {
        // Si el usuario cancela el diálogo nativo no mostramos error.
      })
      return
    }
    if (navigator.clipboard) {
      navigator.clipboard.writeText(`${texto} · ${window.location.href}`)
        .then(() => setMensaje('Enlace copiado al portapapeles'))
        .catch(() => setMensaje('Comparte Cinecom con tus amigos'))
      return
    }
    setMensaje('Comparte Cinecom con tus amigos')
  }

  const verContenido = (contenido: Contenido) => {
    // Las series siempre abren su vista de temporadas, incluso sin VIP.
    // Dentro del selector se muestra la vista previa y se bloquea la reproducción.
    if (contenido.tipo === 'serie') {
      setSelectorSerie(contenido)
      return
    }

    if (!puedeVer(contenido)) {
      setSeleccionada(null)
      setPendiente(contenido)
      setVista('suscripcion')
      setMensaje('Compra la película o activa VIP para verla completa')
      return
    }

    setSeleccionada(null)
    setEpisodioActual(null)
    setReproductor(contenido)
  }

  const solicitarVipSerie = () => {
    if (!selectorSerie) return
    const contenido = selectorSerie
    setSelectorSerie(null)
    setSeleccionada(null)
    setPendiente(contenido)
    setVista('suscripcion')
    setMensaje('Compra la serie o activa VIP para reproducir los episodios')
  }

  const reproducirEpisodio = (episodio: Episodio, temporada: number) => {
    if (!selectorSerie) return
    setEpisodioActual({ temporada, episodio })
    setReproductor(selectorSerie)
  }

  // Compra simulada: POST /api/compras (individual o membresía).
  const comprar = async (opcion: OpcionCompra, tarjeta: DatosTarjeta) => {
    try {
      if (opcion.tipo === 'individual') {
        await api.comprarContenido(opcion.contenido.id, tarjeta)
        setComprados((lista) => [...lista, opcion.contenido.id])
        setMensaje(`¡Compraste “${opcion.contenido.titulo}”! Ya puedes verlo`)
      } else {
        const respuesta = await api.comprarMembresia(opcion.plan.id, tarjeta)
        setSuscripcion(respuesta.suscripcion)
        setMensaje('¡Suscripción VIP activada! Ya puedes ver películas y series completas')
      }
      return null
    } catch (causa) {
      return manejarError(causa)
    }
  }

  const cancelarSuscripcion = async () => {
    try {
      await api.cancelarSuscripcion()
      setSuscripcion(null)
      setPendiente(null)
      setMensaje('Tu suscripción VIP fue cancelada')
    } catch (causa) {
      manejarError(causa)
    }
  }

  const verPendiente = () => {
    if (!pendiente) {
      navegar('inicio')
      return
    }

    const contenido = pendiente
    setPendiente(null)
    setVista('inicio')

    if (contenido.tipo === 'serie') {
      setSeleccionada(contenido)
      setSelectorSerie(contenido)
    } else {
      setEpisodioActual(null)
      setReproductor(contenido)
    }
  }

  return (
    <div className="app">
      <a className="saltar" href="#contenido">Saltar al contenido</a>

      <Navbar
        vista={vista}
        favoritos={favoritos.length}
        suscripcion={suscripcion}
        usuario={usuario}
        busqueda={busqueda}
        menuAbierto={menuAbierto}
        onMenu={setMenuAbierto}
        onNavegar={navegar}
        onAbrirCatalogo={abrirCatalogo}
        onBuscar={buscar}
      />

      <main id="contenido">
        {catalogo.length === 0 && vista !== 'cuenta' && (
          <div className="pagina">
            <div className="vacio">
              {errorCatalogo ? (
                <>
                  <span className="vacio__icono"><span aria-hidden="true">!</span></span>
                  <h2>No se pudo cargar el catálogo</h2>
                  <p>{errorCatalogo}</p>
                </>
              ) : (
                <><span className="spinner" /><p>Cargando catálogo…</p></>
              )}
            </div>
          </div>
        )}

        {catalogo.length > 0 && vista === 'inicio' && (
          <Inicio
            catalogo={catalogo}
            favoritos={favoritos}
            suscripcion={suscripcion}
            puedeVer={puedeVer}
            onAbrir={setSeleccionada}
            onFavorito={alternarFavorito}
            onTrailer={setTrailer}
            onVerContenido={verContenido}
            onAbrirCatalogo={abrirCatalogo}
            onGenero={filtrarPorGenero}
            onVip={() => navegar('suscripcion')}
          />
        )}

        {catalogo.length > 0 && vista === 'catalogo' && (
          <Catalogo
            catalogo={catalogo}
            favoritos={favoritos}
            busqueda={busqueda}
            filtroTipo={filtroTipo}
            filtroGenero={filtroGenero}
            orden={orden}
            onBuscar={buscar}
            onTipo={setFiltroTipo}
            onGenero={setFiltroGenero}
            onOrden={setOrden}
            onLimpiar={limpiarFiltros}
            onAbrir={setSeleccionada}
            onFavorito={alternarFavorito}
          />
        )}

        {catalogo.length > 0 && vista === 'favoritos' && (
          <Favoritos
            catalogo={catalogo}
            favoritos={favoritos}
            onAbrir={setSeleccionada}
            onFavorito={alternarFavorito}
            onAbrirCatalogo={() => abrirCatalogo('todos')}
            onLimpiar={limpiarFavoritos}
          />
        )}

        {catalogo.length > 0 && vista === 'suscripcion' && (
          <PaginaSuscripcion
            key={pendiente?.id ?? 'planes'}
            usuario={usuario}
            suscripcion={suscripcion}
            contenidoPendiente={pendiente}
            pendienteComprado={Boolean(pendiente && comprados.includes(pendiente.id))}
            onComprar={comprar}
            onCancelar={cancelarSuscripcion}
            onVerPendiente={verPendiente}
            onAbrirCatalogo={() => abrirCatalogo('todos')}
            onIniciarSesion={() => pedirSesion('Inicia sesión o crea una cuenta para comprar')}
          />
        )}

        {vista === 'cuenta' && (
          <Cuenta
            usuario={usuario}
            suscripcion={suscripcion}
            onLogin={iniciarSesion}
            onRegistro={registrarse}
            onCerrarSesion={() => {
              cerrarSesion()
              navegar('inicio')
            }}
            onCancelarSuscripcion={cancelarSuscripcion}
            onVip={() => navegar('suscripcion')}
            onAbrirCatalogo={() => abrirCatalogo('todos')}
          />
        )}
      </main>

      <Footer
        onNavegar={navegar}
        onAbrirCatalogo={abrirCatalogo}
        onGenero={filtrarPorGenero}
      />

      {seleccionada && (
        <ModalDetalle
          key={`detalle-${seleccionada.id}`}
          contenido={seleccionada}
          favorito={favoritos.includes(seleccionada.id)}
          suscrito={puedeVer(seleccionada)}
          comprado={comprados.includes(seleccionada.id)}
          onCerrar={() => setSeleccionada(null)}
          onFavorito={alternarFavorito}
          onTrailer={setTrailer}
          onVerContenido={verContenido}
          onCompartir={compartir}
          onSeleccionar={setSeleccionada}
        />
      )}

      {selectorSerie && (
        <ModalTemporadas
          key={selectorSerie.id}
          contenido={selectorSerie}
          suscrito={puedeVer(selectorSerie)}
          onCerrar={() => setSelectorSerie(null)}
          onReproducir={reproducirEpisodio}
          onSolicitarVip={solicitarVipSerie}
        />
      )}

      {trailer && <ModalTrailer contenido={trailer} onCerrar={() => setTrailer(null)} />}

      {reproductor && puedeVer(reproductor) && (
        <Reproductor
          key={episodioActual
            ? `${reproductor.id}-${episodioActual.temporada}-${episodioActual.episodio.numero}`
            : reproductor.id}
          contenido={reproductor}
          suscripcion={suscripcion}
          episodio={episodioActual}
          onCerrar={() => {
            setReproductor(null)
            setEpisodioActual(null)
          }}
        />
      )}

      {!reproductor && <Toast mensaje={mensaje} />}
    </div>
  )
}

export default App
