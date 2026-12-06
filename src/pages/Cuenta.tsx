import { useEffect, useState } from 'react'
import type { FormEvent } from 'react'
import type { Compra, Suscripcion, Usuario } from '../types'
import { api } from '../api'
import { Icono } from '../components/Icono'
import { unirClases } from '../utils'

type Props = {
  usuario: Usuario | null
  suscripcion: Suscripcion | null
  onLogin: (email: string, password: string) => Promise<string | null>
  onRegistro: (nombre: string, email: string, password: string) => Promise<string | null>
  onCerrarSesion: () => void
  onCancelarSuscripcion: () => void
  onVip: () => void
  onAbrirCatalogo: () => void
}

const fecha = (valor: string) =>
  new Date(valor).toLocaleDateString('es-MX', { day: 'numeric', month: 'short', year: 'numeric' })

export function Cuenta(props: Props) {
  return props.usuario ? <Perfil {...props} usuario={props.usuario} /> : <Acceso {...props} />
}

// ---------- Inicio de sesión y registro ----------
function Acceso({ onLogin, onRegistro }: Props) {
  const [modo, setModo] = useState<'login' | 'registro'>('login')
  const [nombre, setNombre] = useState('')
  const [email, setEmail] = useState('')
  const [password, setPassword] = useState('')
  const [error, setError] = useState('')
  const [enviando, setEnviando] = useState(false)

  const enviar = async (event: FormEvent<HTMLFormElement>) => {
    event.preventDefault()
    // Validación rápida en el navegador; el servidor vuelve a validar todo.
    if (modo === 'registro' && nombre.trim().length < 2) return setError('Escribe tu nombre.')
    if (!/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(email.trim())) return setError('Escribe un correo válido.')
    if (modo === 'registro' && (password.length < 8 || !/[A-Za-z]/.test(password) || !/\d/.test(password))) {
      return setError('La contraseña debe tener al menos 8 caracteres, con letras y números.')
    }
    if (!password) return setError('Escribe tu contraseña.')

    setEnviando(true)
    setError('')
    const resultado = modo === 'login'
      ? await onLogin(email.trim(), password)
      : await onRegistro(nombre.trim(), email.trim(), password)
    setEnviando(false)
    if (resultado) setError(resultado)
  }

  const cambiarModo = (nuevo: 'login' | 'registro') => {
    setModo(nuevo)
    setError('')
  }

  return (
    <div className="pagina pagina--cuenta">
      <section className="acceso">
        <div className="acceso__intro">
          <span className="seccion__eyebrow"><Icono nombre="corona" size={14} /> Tu cuenta Cinecom</span>
          <h1 className="cabecera-pagina__titulo">
            {modo === 'login' ? 'Bienvenido de vuelta' : 'Crea tu cuenta'}
          </h1>
          <p className="cabecera-pagina__texto">
            Con tu cuenta guardas tus favoritos, compras títulos individuales o te suscribes a VIP,
            y consultas tu historial de compras desde cualquier dispositivo.
          </p>
        </div>

        <div className="acceso__tarjeta">
          <div className="acceso__tabs" role="tablist">
            <button
              type="button"
              role="tab"
              aria-selected={modo === 'login'}
              className={unirClases('tab', modo === 'login' && 'tab--activo')}
              onClick={() => cambiarModo('login')}
            >
              Iniciar sesión
            </button>
            <button
              type="button"
              role="tab"
              aria-selected={modo === 'registro'}
              className={unirClases('tab', modo === 'registro' && 'tab--activo')}
              onClick={() => cambiarModo('registro')}
            >
              Registrarme
            </button>
          </div>

          <form onSubmit={enviar} noValidate>
            {modo === 'registro' && (
              <div className="campo">
                <label htmlFor="cuenta-nombre">Nombre</label>
                <input
                  id="cuenta-nombre"
                  type="text"
                  value={nombre}
                  autoComplete="name"
                  maxLength={80}
                  onChange={(event) => setNombre(event.target.value)}
                />
              </div>
            )}
            <div className="campo">
              <label htmlFor="cuenta-email">Correo electrónico</label>
              <input
                id="cuenta-email"
                type="email"
                value={email}
                autoComplete="email"
                maxLength={120}
                onChange={(event) => setEmail(event.target.value)}
              />
            </div>
            <div className="campo">
              <label htmlFor="cuenta-password">Contraseña</label>
              <input
                id="cuenta-password"
                type="password"
                value={password}
                autoComplete={modo === 'login' ? 'current-password' : 'new-password'}
                maxLength={72}
                onChange={(event) => setPassword(event.target.value)}
              />
              {modo === 'registro' && <span className="campo__ayuda">Mínimo 8 caracteres, con letras y números.</span>}
            </div>

            {error && <p className="campo__error" role="alert">{error}</p>}

            <button type="submit" className="boton boton--primario boton--bloque" disabled={enviando}>
              {enviando
                ? <><span className="spinner" /> Un momento...</>
                : (modo === 'login' ? 'Entrar' : 'Crear cuenta')}
            </button>
          </form>
        </div>
      </section>
    </div>
  )
}

// ---------- Perfil e historial de compras ----------
function Perfil({
  usuario,
  suscripcion,
  onCerrarSesion,
  onCancelarSuscripcion,
  onVip,
  onAbrirCatalogo,
}: Props & { usuario: Usuario }) {
  const [compras, setCompras] = useState<Compra[] | null>(null)
  const [error, setError] = useState('')

  // El historial se pide con el token de la sesión: el servidor solo devuelve
  // las compras del usuario autenticado.
  useEffect(() => {
    api.historial()
      .then(setCompras)
      .catch((causa: Error) => setError(causa.message))
  }, [suscripcion])

  const total = (compras ?? []).reduce((suma, compra) => suma + compra.monto, 0)

  const cancelar = () => {
    if (window.confirm('¿Seguro que quieres cancelar tu suscripción VIP?')) onCancelarSuscripcion()
  }

  return (
    <div className="pagina pagina--cuenta">
      <header className="cabecera-pagina">
        <div>
          <span className="seccion__eyebrow"><Icono nombre="corona" size={14} /> Mi cuenta</span>
          <h1 className="cabecera-pagina__titulo">Hola, {usuario.nombre.split(' ')[0]}</h1>
          <p className="cabecera-pagina__texto">
            {usuario.email} · miembro desde el {fecha(usuario.creadoEn)}
          </p>
        </div>
        <div className="cabecera-pagina__stats">
          <div className="stat"><strong>{compras?.length ?? '—'}</strong><span>Compras</span></div>
          <div className="stat"><strong>${total.toFixed(2)}</strong><span>Total USD</span></div>
          <div className="stat"><strong>{suscripcion ? 'VIP' : '—'}</strong><span>Membresía</span></div>
        </div>
      </header>

      <section className="cuenta-plan">
        <div className="cuenta-plan__icono"><Icono nombre="corona" size={22} /></div>
        <div className="cuenta-plan__texto">
          {suscripcion ? (
            <>
              <h2>{suscripcion.plan}</h2>
              <p>Vigente hasta el {fecha(suscripcion.fin)} · ${suscripcion.precio.toFixed(2)} USD {suscripcion.periodo}</p>
            </>
          ) : (
            <>
              <h2>Sin membresía activa</h2>
              <p>Suscríbete a VIP o compra títulos por separado.</p>
            </>
          )}
        </div>
        <div className="cuenta-plan__acciones">
          {suscripcion ? (
            <button type="button" className="boton-texto boton-texto--peligro" onClick={cancelar}>
              Cancelar suscripción
            </button>
          ) : (
            <button type="button" className="boton boton--primario" onClick={onVip}>
              <Icono nombre="corona" size={16} /> Hazte VIP
            </button>
          )}
          <button type="button" className="boton boton--cristal" onClick={onCerrarSesion}>
            Cerrar sesión
          </button>
        </div>
      </section>

      <section className="seccion">
        <div className="seccion__cabecera">
          <div className="seccion__titulo-grupo">
            <span className="seccion__eyebrow">Historial</span>
            <h2 className="seccion__titulo">Mis compras</h2>
          </div>
        </div>

        {error && <p className="campo__error">{error}</p>}

        {compras === null && !error && <div className="vacio"><span className="spinner" /></div>}

        {compras && compras.length === 0 && (
          <div className="vacio">
            <span className="vacio__icono"><Icono nombre="tarjeta" size={30} /></span>
            <h2>Aún no tienes compras</h2>
            <p>Cuando compres un título o una membresía aparecerá aquí.</p>
            <button type="button" className="boton boton--primario" onClick={onAbrirCatalogo}>
              Explorar catálogo
            </button>
          </div>
        )}

        {compras && compras.length > 0 && (
          <div className="historial">
            <table>
              <thead>
                <tr>
                  <th>Fecha</th>
                  <th>Concepto</th>
                  <th>Tipo</th>
                  <th>Tarjeta</th>
                  <th className="historial__monto">Monto</th>
                </tr>
              </thead>
              <tbody>
                {compras.map((compra) => (
                  <tr key={compra.id}>
                    <td>{fecha(compra.fecha)}</td>
                    <td>
                      <div className="historial__concepto">
                        {compra.poster
                          ? <img src={compra.poster} alt="" loading="lazy" />
                          : <span className="historial__icono"><Icono nombre="corona" size={16} /></span>}
                        <div>
                          <strong>{compra.titulo ?? compra.plan}</strong>
                          <small>
                            {compra.tipo === 'membresia'
                              ? (compra.estadoSuscripcion === 'activa' && compra.vigenteHasta && new Date(compra.vigenteHasta) > new Date()
                                ? `Vigente hasta el ${fecha(compra.vigenteHasta)}`
                                : 'Finalizada')
                              : (compra.tipoContenido === 'serie' ? 'Serie · acceso permanente' : 'Película · acceso permanente')}
                          </small>
                        </div>
                      </div>
                    </td>
                    <td>
                      <span className={unirClases('historial__tipo', compra.tipo === 'membresia' && 'historial__tipo--vip')}>
                        {compra.tipo === 'membresia' ? 'Membresía' : 'Individual'}
                      </span>
                    </td>
                    <td>•••• {compra.tarjetaUltimos4}</td>
                    <td className="historial__monto">${compra.monto.toFixed(2)}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        )}
      </section>
    </div>
  )
}
