# Sistema de apoyo al monitoreo y trazabilidad de pozos - Equipo 7

## Qué es la solución

La propuesta consiste en una plataforma de apoyo para la revisión de datos de monitoreo de pozos de Codelco Chuquicamata. Su propósito es facilitar la detección oportuna de anomalías, centralizar la información necesaria para revisar cada evento y mantener la trazabilidad de las acciones y tickets asociados.

La solución busca disminuir la revisión manual de grandes volúmenes de datos y presentar al analista información priorizada para apoyar su trabajo. Los datos originales no se modifican automáticamente y la validación humana se mantiene antes de gestionar o enviar un ticket.

### Problema observado

El problema se presenta durante la revisión periódica de los datos de monitoreo de pozos y la preparación de antecedentes asociados a la DGA. El ingeniero o analista de monitoreo de Unisource debe revisar registros provenientes de múltiples pozos, identificar anomalías y relacionarlas con su evidencia y gestión correspondiente.

Cuando una anomalía no se detecta oportunamente, su gestión puede iniciarse fuera del plazo operacional definido para el proceso, generando revisiones posteriores, regularizaciones y mayor dificultad para mantener la trazabilidad de lo ocurrido.

El problema fue identificado a partir de la experiencia directa de un integrante del equipo en el proceso de monitoreo. Al trabajar con información horaria, cada pozo puede generar 24 registros diarios por variable, a los que se suman otras variables, pozos y antecedentes necesarios para revisar cada evento.

### Datos y detección de anomalías

Para el MVP, los datos serán incorporados mediante archivos exportados desde las fuentes de monitoreo, principalmente en formatos CSV o Excel. En esta etapa no se considera necesaria una conexión directa en tiempo real con los sistemas de origen.

Una anomalía corresponde a una condición detectada mediante reglas definidas y verificables sobre los datos. Entre ellas se consideran registros faltantes, valores duplicados, lecturas en cero, superación de umbrales, inconsistencias entre caudal y totalizador y cambios bruscos en las variables monitoreadas.

El sistema identifica y prioriza estas condiciones para facilitar su revisión, pero la validación final y la decisión sobre su gestión permanecen en el responsable del proceso.

### Cómo se evaluará el resultado

Para comprobar si la solución mejora el proceso actual se utilizarán indicadores medibles:

- tiempo requerido para revisar las anomalías de un período;
- porcentaje de anomalías que mantienen evidencia asociada;
- porcentaje de tickets vinculados al evento que los originó;
- tiempo transcurrido entre la detección de una anomalía y su revisión.

Antes de comparar el MVP con el proceso actual se medirá una línea base del tiempo que requiere hoy la revisión manual.

Como meta de diseño, el MVP deberá mantener trazabilidad entre el 100 % de los tickets registrados y la anomalía, pozo, evidencia y gestión que les dieron origen.

### Capas de la solución

La capa dominante es el conocimiento, ya que transforma los datos de monitoreo en anomalías priorizadas que pueden ser revisadas por el analista.

La solución incorpora además una capa de automatización, encargada de aplicar reglas para detectar y clasificar condiciones anómalas sin revisar manualmente todos los registros.

Finalmente, existe una capa de registro que conserva la evidencia, las acciones realizadas, el estado de cada evento y los tickets asociados, permitiendo mantener la trazabilidad de la gestión.

### Qué es un ticket

Un ticket es el registro formal utilizado para gestionar una anomalía que, después de ser revisada por el analista, requiere una acción o seguimiento.

El ticket queda relacionado con el pozo, la fecha del evento, el tipo de anomalía, la evidencia disponible, la gestión realizada y su estado.

El sistema no toma automáticamente la decisión final de generar un ticket. El analista revisa la evidencia y valida previamente si corresponde continuar con la gestión.

## Para quién es

El usuario directo es el ingeniero o analista de monitoreo de Unisource Ingeniería, responsable de revisar los datos de los pozos, analizar las anomalías detectadas y registrar su gestión y trazabilidad.

El receptor de la información es el profesional responsable del control hídrico en el área de Aguas y Relaves de Codelco Chuquicamata, quien utiliza los antecedentes consolidados para apoyar el seguimiento del recurso hídrico y el cumplimiento asociado a la DGA.

El supervisor o jefatura responsable del servicio de monitoreo de Unisource valida las acciones operacionales realizadas sobre los eventos. El acceso y uso de los datos debe mantenerse bajo las autorizaciones definidas por Codelco como responsable de la información monitoreada.

## Arquitectura del Avance 8

El Avance 8 convierte la prueba de concepto del Avance 7 en una aplicación con autenticación, control de acceso por rol y registro de gestiones con auditoría. El detalle de permisos, políticas y verificaciones está en [docs/permisos.md](docs/permisos.md).

| Componente | Función | Ubicación |
| --- | --- | --- |
| Interfaz privada | Panel para registrar y consultar gestiones. Solo se entrega a usuarios autenticados con perfil activo y rol autorizado. | `src/private/panel.html`, `api/panel.mjs` |
| Autenticación | Inicio, verificación y cierre de sesión con Supabase Auth. Cookies con atributos HttpOnly, Secure y SameSite. | `src/auth.mjs`, `src/sesion.mjs`, `api/auth.mjs` |
| Autorización | Verifica identidad, perfil activo y rol en el servidor para cada solicitud. | `src/autorizacion.mjs` |
| API de gestión | Operaciones de registro, consulta, cierre y anulación de gestiones, con validación de datos y permisos. | `api/gestion.mjs`, `src/gestion-rest.mjs` |
| Base de datos | PostgreSQL en Supabase con RLS, permisos mínimos por columna, control de transiciones de estado y auditoría automática. | `db/001_esquema_inicial.sql`, `db/002_seguridad_y_validaciones.sql` |
| Publicación | Vercel, con las rutas del panel dirigidas al controlador que comprueba la sesión. | `vercel.json` |

### Flujo de una solicitud

1. El usuario inicia sesión y Supabase Auth entrega la sesión en cookies seguras.
2. El servidor comprueba la sesión, el perfil activo y el rol antes de entregar el panel o atender la API.
3. La operación llega a PostgreSQL con la identidad del usuario, donde las políticas RLS y los permisos por columna vuelven a restringirla.
4. La base asigna automáticamente la identidad, el estado inicial, la fecha y los campos de auditoría. Los usuarios no pueden fijarlos.

El principio de diseño es la denegación por defecto en tres niveles: autenticación, verificación en el servidor y políticas en la base de datos. Ocultar botones en el navegador no es un mecanismo de seguridad.

### Roles

| Rol | Puede |
| --- | --- |
| Analista | Registrar gestiones y consultar solo las propias, sobre eventos con respaldo suficiente. No puede cerrar ni anular. |
| Supervisor | Consultar todas las gestiones, cerrarlas o anularlas con justificación. No crea gestiones. |
| Administrador | Sin acceso operativo a gestiones. |
| Sin sesión | Sin acceso. |

Estados permitidos: Registrada → Cerrada o Anulada, y Cerrada → Anulada. Anulada es definitivo y no existe eliminación física.

### Robustecimiento funcional

La aplicación valida los datos tanto en el formulario como en el servidor. Rechaza comentarios vacíos o de más de 300 caracteres, reconoce solicitudes repetidas con el mismo folio, conserva los datos del formulario ante fallos de conexión y responde con códigos claros ante registros inexistentes. Ver [docs/robustecimiento.md](docs/robustecimiento.md) y [docs/pruebas-funcionales.md](docs/pruebas-funcionales.md).

## Cómo se instala y se ejecuta

Requiere Node.js 24.

1. Clona este repositorio y abre una terminal en su raíz.
2. Crea un proyecto en Supabase y ejecuta, en ese orden, `db/001_esquema_inicial.sql` y `db/002_seguridad_y_validaciones.sql`. No vuelvas a ejecutarlos sobre una base ya configurada sin revisar su estado.
3. Copia `.env.example` y completa `SUPABASE_URL` y `SUPABASE_PUBLISHABLE_KEY`. Usa solo la clave publicable. Las claves secretas no deben ir en el navegador ni en el repositorio. El archivo conserva además las variables `TURSO_*` heredadas del Avance 7.
4. Ejecuta `npm run dev` para el modo local.
5. Ejecuta `npm test` para correr las pruebas automatizadas.

Los datos y las cuentas de evaluación son ficticios. Las credenciales de evaluación se entregan a la profesora por correo electrónico.

### Publicación

- **Dirección pública en Vercel:** https://proyecto-pozos-app.vercel.app
- **Video de 1 a 2 minutos (PoC del Avance 7):** https://drive.google.com/file/d/18-KrztY35g75AMe-iVTkiagLQ9COtO_B/view

En Vercel, las variables de entorno se configuran en el proyecto y `main` es la rama de producción. La validación del despliegue definitivo de producción del Avance 8 sigue pendiente. Las verificaciones reales se hicieron en Vercel Preview.

## En qué estado está

Avance 8 integrado y verificado en Vercel Preview y Supabase:

- autenticación, autorización compartida y políticas RLS implementadas;
- 56 de 56 pruebas automatizadas aprobadas (con servicios simulados);
- 26 de 26 comprobaciones SQL aprobadas;
- 5 de 5 verificaciones reales de integración aprobadas;
- pruebas funcionales de robustecimiento ejecutadas por Edgar Romero: cuatro resultados favorables y una verificación parcial (interrupción de una solicitud de guardado en curso);
- evidencias gráficas respaldadas en [docs/evidencias/avance8](docs/evidencias/avance8/README.md).

Pendiente: revisión e integración de las pruebas independientes de seguridad, validación del alcance de la revisión del historial Git, video de seguridad, validación del despliegue definitivo de producción e integración final hacia `dev` y `main`.

El alcance restante del MVP (detección automática, carga de archivos y emisión de tickets) continúa en diseño.

## Quiénes la desarrollan

Equipo N° 7:

- Omar Carvajal Sepúlveda
- Felipe Hernández Álvarez
- Edgar Romero Sayritupac
- Pablo Urrutia Albornoz

## Avance 4 · Historias de usuario y wireframes

- [Historias de usuario](docs/historias.md)
- [Wireframes del flujo principal](docs/wireframes/)
- [Archivo editable en Figma](https://www.figma.com/design/xj8Y7bch5eofbDyEB6uYeH/WF-15_11_F?node-id=42-288&t=DO14ON8HD4QOk3zK-1)

## Avance 5 · Prototipo navegable y análisis ético

- [Prototipo navegable en Figma](https://www.figma.com/proto/xj8Y7bch5eofbDyEB6uYeH/WF-AquaTrace-AO15112026?node-id=42-288&p=f&t=gDEEILfUkMw6wbEt-0&scaling=min-zoom&content-scaling=fixed&starting-point-node-id=42%3A288&page-id=0%3A1)
- [Documentación del prototipo](docs/prototipo.md)
- [Análisis ético del prototipo](docs/etica.md)

## Documentación complementaria

- [Retroalimentación del Avance 3](docs/unidad1/retroalimentacion_avance3.md)
- [Herramientas de la solución](docs/herramientas.md)
- [Roadmap actualizado](docs/roadmap.md)

## Avance 6 · Diseño de prueba de usuarios

- [Diseño de prueba de usuarios](docs/prueba-usuarios.md)
- [Pauta de validación](docs/pauta-validacion.md)

## Avance 7 · Arquitectura y prueba de concepto

- [Diagrama de componentes, camino delgado y casos de prueba](docs/arquitectura.md) (describe la PoC original con Turso)

## Avance 8 · Seguridad y robustecimiento

- [Permisos, roles y políticas RLS](docs/permisos.md)
- [Robustecimiento funcional](docs/robustecimiento.md)
- [Pruebas funcionales](docs/pruebas-funcionales.md)
- [Verificación real de integración](docs/verificacion_integracion.md)
- [Índice de evidencias](docs/evidencias/avance8/README.md)
