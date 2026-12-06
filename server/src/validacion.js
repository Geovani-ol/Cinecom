// Funciones pequeñas de validación para los datos que llegan al servidor.

export class ErrorValidacion extends Error {
  constructor(mensaje, estado = 400) {
    super(mensaje)
    this.estado = estado
  }
}

export function texto(valor, campo, { min = 1, max = 255 } = {}) {
  if (typeof valor !== 'string') throw new ErrorValidacion(`El campo "${campo}" es obligatorio.`)
  const limpio = valor.trim()
  if (limpio.length < min) throw new ErrorValidacion(`El campo "${campo}" debe tener al menos ${min} caracteres.`)
  if (limpio.length > max) throw new ErrorValidacion(`El campo "${campo}" admite como máximo ${max} caracteres.`)
  return limpio
}

export function email(valor) {
  const limpio = texto(valor, 'email', { min: 5, max: 120 }).toLowerCase()
  if (!/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(limpio)) throw new ErrorValidacion('El correo electrónico no es válido.')
  return limpio
}

export function password(valor) {
  if (typeof valor !== 'string' || valor.length < 8 || valor.length > 72) {
    throw new ErrorValidacion('La contraseña debe tener entre 8 y 72 caracteres.')
  }
  if (!/[A-Za-z]/.test(valor) || !/\d/.test(valor)) {
    throw new ErrorValidacion('La contraseña debe incluir letras y números.')
  }
  return valor
}

export function enteroPositivo(valor, campo) {
  const numero = Number(valor)
  if (!Number.isInteger(numero) || numero <= 0) throw new ErrorValidacion(`El campo "${campo}" no es válido.`)
  return numero
}

// Valida una tarjeta de prueba. No se guarda: solo se conservan los últimos 4 dígitos.
export function tarjeta(valor) {
  if (!valor || typeof valor !== 'object') throw new ErrorValidacion('Faltan los datos de pago.')
  texto(valor.nombre, 'nombre en la tarjeta', { min: 3, max: 80 })
  const numero = String(valor.numero ?? '').replace(/\D/g, '')
  if (numero.length < 15 || numero.length > 16) throw new ErrorValidacion('El número de tarjeta debe tener 15 o 16 dígitos.')
  const vencimiento = String(valor.vencimiento ?? '')
  const partes = /^(\d{2})\/(\d{2})$/.exec(vencimiento)
  if (!partes) throw new ErrorValidacion('El vencimiento debe tener el formato MM/AA.')
  const mes = Number(partes[1])
  const anio = 2000 + Number(partes[2])
  if (mes < 1 || mes > 12) throw new ErrorValidacion('El mes de vencimiento no es válido.')
  const finDeMes = new Date(anio, mes, 0, 23, 59, 59)
  if (finDeMes < new Date()) throw new ErrorValidacion('La tarjeta está vencida.')
  if (!/^\d{3,4}$/.test(String(valor.cvv ?? ''))) throw new ErrorValidacion('El CVV debe tener 3 o 4 dígitos.')
  return { ultimos4: numero.slice(-4) }
}
