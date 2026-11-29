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





## Cómo se instala y se ejecuta

La versión correspondiente al Avance 8 amplía la
prueba de concepto desarrollada durante el Avance 7.

La aplicación permite registrar decisiones sobre
eventos ficticios de monitoreo, consultar gestiones
y realizar cambios de estado según los permisos
del usuario autenticado.

### Arquitectura actual

| Componente | Tecnología |
| --- | --- |
| Interfaz de usuario | HTML, CSS y JavaScript |
| Backend | Node.js 24 |
| Servicios de aplicación | Vercel Functions |
| Base de datos | PostgreSQL mediante Supabase |
| Autenticación | Supabase Auth |
| Seguridad de datos | Políticas RLS y permisos por columna |
| Control de versiones | GitHub |
| Pruebas automatizadas | Node.js y GitHub Actions |
| Despliegue | Vercel |

La interfaz envía las solicitudes al servidor,
donde se verifican la sesión, el rol del usuario
y las reglas de validación correspondientes.

Supabase mantiene las restricciones de integridad
y las políticas de acceso sobre los registros.

### Preparación del entorno

1. Clonar el repositorio.
2. Instalar Node.js 24.
3. Configurar un entorno de demostración en Supabase.
4. Revisar los archivos SQL del directorio db.
5. Configurar las variables de entorno en Vercel.
6. Habilitar las cuentas ficticias de evaluación.
7. Ejecutar las pruebas automatizadas.

Los archivos de implementación de la base de datos son:

- [Esquema inicial](db/001_esquema_inicial.sql)
- [Seguridad y validaciones](db/002_seguridad_y_validaciones.sql)

Estos archivos están destinados a configurar un
entorno nuevo. No deben ejecutarse nuevamente
sobre una base de datos existente sin revisar
previamente su configuración.

### Variables de entorno

| Variable | Descripción |
| --- | --- |
| SUPABASE_URL | Dirección del proyecto Supabase. |
| SUPABASE_PUBLISHABLE_KEY | Clave publicable utilizada por el servidor para conectarse a Supabase. |

Las variables se configuran en Vercel para los
entornos Preview y Production.

Los valores de configuración y las credenciales
de evaluación no se incorporan al repositorio.

La aplicación utiliza la sesión del usuario para
realizar las operaciones sujetas a las políticas RLS.

El archivo [.env.example](.env.example) contiene
los nombres de las variables de referencia.

Las variables de Turso pertenecen a la arquitectura
anterior del Avance 7 y se mantienen como referencia
histórica.

### Ejecución de pruebas automatizadas

Desde una terminal ubicada en la raíz del repositorio,
utilizando Node.js 24, ejecutar:

```bash
npm test
```

Las pruebas verifican los mecanismos de autenticación,
autorización, validación de datos y operaciones
sobre las gestiones.

También se ejecutan mediante GitHub Actions.

El comando npm run dev corresponde al servidor
local de la arquitectura anterior del Avance 7.

Este modo no representa actualmente el entorno
integrado de autenticación y seguridad del Avance 8.

Para evaluar el funcionamiento real de la versión
actual se utiliza la aplicación desplegada en
Vercel y conectada a Supabase.

### Publicación de la aplicación

- **Dominio de producción:** https://proyecto-pozos-app.vercel.app
- **Rama de producción:** main
- **Entorno de integración:** Vercel Preview

La publicación definitiva del Avance 8 se realizará
mediante la integración de las ramas de trabajo
hacia dev y posteriormente hacia main.

Una vez publicada, la aplicación deberá permitir
el acceso a su página de inicio de sesión sin
requerir una cuenta de Vercel.

El acceso al panel interno requiere una cuenta
autorizada de Aqua Trace.

La validación definitiva de producción permanece
pendiente hasta completar la integración del equipo.

### Evaluación de la aplicación

La evaluación utiliza exclusivamente cuentas
y datos ficticios.

| Rol | Operaciones permitidas |
| --- | --- |
| Analista | Registrar y consultar sus propias gestiones. |
| Supervisor | Consultar todas las gestiones, cerrar y anular registros. |

Ambos roles pueden consultar el resumen operativo
agregado.

Las credenciales de evaluación se entregan
directamente a la profesora por correo electrónico.

No se incluyen contraseñas, tokens de acceso ni
claves secretas en el repositorio.

## En qué estado está

El proyecto cuenta con los siguientes avances:

- Definición del desafío y propuesta de valor.
- Identificación de usuarios y beneficiarios.
- Alcance preliminar y roadmap.
- Historias de usuario y wireframes.
- Prototipo navegable del flujo principal.
- Diseño de prueba de usuarios.
- Arquitectura de la prueba de concepto.
- Registro y persistencia de gestiones.
- Operaciones de consulta, cierre y anulación.
- Validación de datos en el formulario,
  servidor y base de datos.
- Autenticación y gestión de sesiones.
- Autorización según roles y pertenencia.
- Políticas RLS y permisos por columna.
- Resumen operativo y campos de auditoría.
- Pruebas automatizadas.
- Verificaciones reales de integración.

El alcance actual se concentra en el objeto GESTION
y sus tablas asociadas, de acuerdo con los requisitos
del Avance 8.

El resto de las funcionalidades propuestas para el MVP
continúa en etapas posteriores de desarrollo.

El desarrollo integrado fue verificado en Vercel
Preview y Supabase.

La revisión de las pruebas independientes y la
publicación definitiva permanecen pendientes.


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

- [Diagrama de componentes, camino delgado y casos de prueba](docs/arquitectura.md)
