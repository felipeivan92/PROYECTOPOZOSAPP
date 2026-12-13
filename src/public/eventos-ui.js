// Interfaz del flujo principal del Avance 9. Los eventos siempre provienen
// de /api/eventos bajo sesión; no hay una lista de decisiones inventada en el navegador.
const rango = { Alta: 0, Media: 1, Baja: 2 };
const decimal = new Intl.NumberFormat('es-CL', { maximumFractionDigits: 3 });

export function ordenarPorPrioridad(eventos) {
  return [...eventos].sort((a, b) => (rango[a.prioridad] ?? 3) - (rango[b.prioridad] ?? 3)
    || Number(a.id_evento) - Number(b.id_evento));
}

export function textoDato(valor) {
  if (valor === null || valor === undefined || valor === '') return 'Antecedente no disponible';
  return String(valor);
}

export function textoMedicion(valor, unidad = '') {
  if (valor === null || valor === undefined || valor === '') return 'Antecedente no disponible';
  const numero = Number(valor);
  return Number.isFinite(numero) ? decimal.format(numero) + (unidad ? ' ' + unidad : '') : 'Antecedente no disponible';
}

export function fechaEvento(valor) {
  if (!valor) return 'Antecedente no disponible';
  const fecha = new Date(valor);
  return Number.isNaN(fecha.getTime()) ? 'Antecedente no disponible' : fecha.toLocaleString('es-CL');
}

function celda(texto) {
  const elemento = document.createElement('td');
  elemento.textContent = texto;
  return elemento;
}

function clasificacion(prioridad) {
  const dato = document.createElement('span');
  dato.className = 'prioridad';
  if (Object.hasOwn(rango, prioridad)) dato.dataset.prioridad = prioridad;
  dato.textContent = textoDato(prioridad);
  return dato;
}

function filaEvento(registro, seleccionar) {
  const fila = document.createElement('tr');
  fila.append(
    celda(String(registro.id_evento)),
    celda(textoDato(registro.codigo_pozo)),
    celda(textoDato(registro.tipo_anomalia))
  );
  const prioridad = document.createElement('td');
  prioridad.append(clasificacion(registro.prioridad));
  fila.append(prioridad, celda(registro.respaldo_suficiente === true ? 'Con respaldo' : 'Pendiente'));
  const seleccion = document.createElement('td');
  const boton = document.createElement('button');
  boton.type = 'button';
  boton.className = 'secundario';
  boton.textContent = 'Revisar';
  boton.setAttribute('aria-label', 'Revisar antecedentes del evento ' + registro.id_evento);
  boton.addEventListener('click', () => seleccionar(registro.id_evento));
  seleccion.append(boton);
  fila.append(seleccion);
  return fila;
}

export function mostrarDetalleEvento(registro) {
  const campos = {
    '#codigo-obra': textoDato(registro?.codigo_obra),
    '#fecha-evento': fechaEvento(registro?.fecha_evento),
    '#tipo-anomalia': textoDato(registro?.tipo_anomalia),
    '#valor-medido': textoMedicion(registro?.valor_medido, registro?.unidad_medida),
    '#limite': textoMedicion(registro?.limite, registro?.unidad_medida),
    '#valor-dga': textoMedicion(registro?.valor_dga, registro?.unidad_medida),
    '#valor-licor': textoMedicion(registro?.valor_licor, registro?.unidad_medida),
    '#prioridad-evento': textoDato(registro?.prioridad),
    '#estado-respaldo': registro ? (registro.respaldo_suficiente === true ? 'Suficiente' : 'Insuficiente: gestión bloqueada') : 'No disponible'
  };
  for (const [id, texto] of Object.entries(campos)) {
    const destino = document.querySelector(id);
    if (destino) destino.textContent = texto;
  }
}

export function mostrarTrazabilidad(gestiones, idEvento, puedeMostrar = true) {
  const aviso = document.querySelector('#trazabilidad-estado');
  const lista = document.querySelector('#trazabilidad-lista');
  if (!aviso || !lista) return;
  lista.replaceChildren();
  if (!puedeMostrar || !idEvento) {
    aviso.textContent = 'La trazabilidad se mostrará después de cargar las gestiones autorizadas.';
    return;
  }
  const coincidentes = gestiones.filter(g => String(g.id_evento) === String(idEvento));
  aviso.textContent = coincidentes.length
    ? 'Gestiones visibles asociadas a este evento (' + coincidentes.length + '):'
    : 'No hay gestiones visibles asociadas a este evento.';
  for (const g of coincidentes) {
    const li = document.createElement('li');
    li.textContent = 'Folio ' + g.folio + ' · ' + g.estado + ' · ' + g.accion + ' / ' + g.resultado;
    lista.append(li);
  }
}

// El control de permisos para registrar continúa en el backend /api/gestion y en RLS.
export async function cargarEventosMvp({ select, mapa, alActualizar }) {
  const aviso = document.querySelector('#eventos-estado');
  const cuerpo = document.querySelector('#filas-eventos');
  const tabla = document.querySelector('#tabla-eventos');
  const filtro = document.querySelector('#filtro-prioridad');
  const actualizar = document.querySelector('#actualizar-eventos');
  const marca = select.value;
  if (actualizar) actualizar.disabled = true;
  if (aviso) aviso.textContent = 'Cargando eventos priorizados…';
  if (tabla) tabla.hidden = true;
  select.disabled = true;
  try {
    const respuesta = await fetch('/api/eventos', { cache: 'no-store', signal: AbortSignal.timeout(22000) });
    if (respuesta.status === 401) {
      location.assign('/login.html');
      return;
    }
    const datos = await respuesta.json();
    if (!respuesta.ok) throw new Error(datos.mensaje || 'No se pudieron cargar los eventos.');
    if (!Array.isArray(datos.eventos)) throw new Error('La respuesta de eventos no es válida.');
    const registros = ordenarPorPrioridad(datos.eventos);
    for (const clave of Object.keys(mapa)) delete mapa[clave];
    select.replaceChildren();
    for (const registro of registros) {
      mapa[String(registro.id_evento)] = {
        ...registro,
        pozo: registro.codigo_pozo,
        estado: registro.respaldo_suficiente ? 'En revisión' : 'Pendiente',
        habilitado: registro.respaldo_suficiente === true
      };
      select.add(new Option(registro.id_evento + ' · ' + registro.tipo_anomalia, String(registro.id_evento)));
    }
    select.value = mapa[marca] ? marca : (registros[0] ? String(registros[0].id_evento) : '');
    const seleccionar = id => {
      select.value = String(id);
      select.dispatchEvent(new Event('change'));
      document.querySelector('#evento-titulo')?.scrollIntoView({ behavior: 'smooth', block: 'start' });
    };
    const pintar = () => {
      const prioridad = filtro?.value ?? '';
      const visibles = prioridad ? registros.filter(reg => reg.prioridad === prioridad) : registros;
      cuerpo?.replaceChildren(...visibles.map(reg => filaEvento(reg, seleccionar)));
      if (tabla) tabla.hidden = visibles.length === 0;
      if (aviso) aviso.textContent = !registros.length ? 'No hay eventos de prueba disponibles.' :
        !visibles.length ? 'No hay eventos para el filtro seleccionado.' :
        visibles.length + ' de ' + registros.length + ' eventos de prueba. Todos pueden revisarse.';
    };
    if (filtro) filtro.onchange = pintar;
    pintar();
    select.disabled = !registros.length;
    alActualizar();
  } catch (error) {
    if (aviso) aviso.textContent = 'No se pudieron cargar los eventos. ' + (error.message ?? '') + ' Usa Actualizar para reintentar.';
    select.replaceChildren();
    select.disabled = true;
    for (const clave of Object.keys(mapa)) delete mapa[clave];
    alActualizar();
  } finally {
    if (actualizar) actualizar.disabled = false;
  }
}
