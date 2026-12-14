# Avance 9 · Revisión técnica previa a las pruebas del MVP

**Proyecto:** Aqua Trace — Equipo 7  
**Responsable del plan:** Edgar Romero  
**Fecha:** 12 de diciembre de 2026 (Chile)  
**Autoría de la revisión:** asistida por ChatGPT, pendiente de revisión y aceptación por el responsable.  
**Estado:** revisión técnica previa; no constituye ejecución del plan completo en el entorno desplegado.

## 1. Identificación y evidencia automatizada

- Rama funcional integrada: `dev`, commit `d754c2e85792283da24e6aef4f60684d0fbcd6b7`.
- PR de Omar: [#35](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/35), fusionado en `avance9/validacion-mvp` (`22ef2ce8661a2e4a987247b145b92a90fca84364`).
- PR de integración: [#36](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/36), fusionado hacia `dev`.
- [GitHub Actions, ejecución N.º 50](https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/49053372606), job `150887430296`. Node.js 24.22.3; `npm test`; 66 pruebas, 66 aprobadas, 0 fallidas, 0 omitidas, 0 canceladas. Resultado confirmado mediante consulta de los registros del job, no mediante una nueva ejecución local.
- Las pruebas cubren autenticación, roles, priorización, datos incompletos, trazabilidad, registro, límites de comentarios, transiciones y panel con dependencias simuladas. No acreditan la ejecución real en Supabase/Vercel.
- El despliegue Preview está protegido y la publicación habitual corresponde al Avance 8 al momento de esta revisión. La última verificación de Supabase mostró dos eventos y ninguna de las ocho columnas de la migración 003. Se requiere confirmar nuevamente el estado antes de realizar pruebas funcionales.

## 2. P09-25 · Revisión acotada de secretos en código e historial

**Resultado técnico:** no se detectaron credenciales reales mediante las comprobaciones descritas. Resultado propuesto: satisfactorio dentro del alcance limitado, pendiente de aceptación del responsable y de incorporación al plan formal.

### Alcance del código

Se leyeron los siguientes 30 archivos de `dev`, fijados al commit indicado en el apartado 1:

| Grupo | Archivos |
| --- | --- |
| Configuración | `.env.example`, `.gitignore`, `vercel.json` |
| API | `api/auth.mjs`, `api/gestion.mjs`, `api/eventos.mjs`, `api/panel.mjs` |
| Backend | `src/supabase.mjs`, `src/sesion.mjs`, `src/auth.mjs`, `src/autorizacion.mjs`, `src/local.mjs`, `src/eventos-rest.mjs`, `src/gestion-rest.mjs`, `src/gestion.mjs` |
| Interfaz | `src/public/app.js`, `src/public/eventos-ui.js`, `src/public/login.js`, `src/public/logout.js` |
| SQL | `db/003_eventos_mvp.sql`, `db/002_seguridad_y_validaciones.sql` |
| Tests | `src/eventos-rest.test.mjs`, `src/eventos-ui.test.mjs`, `src/flujo-panel.test.mjs`, `src/auth.test.mjs`, `src/autorizacion.test.mjs`, `src/gestion-rest.test.mjs`, `src/panel.test.mjs`, `src/api-gestion.test.mjs`, `src/gestion.test.mjs` |

Se buscaron patrones de JWT, tokens GitHub, claves secretas de Supabase, claves privadas PEM, claves OpenAI/AWS y URLs PostgreSQL con credenciales. También se buscaron asignaciones literales de contraseñas, secretos y tokens en los 30 archivos. No hubo coincidencias con los patrones de formato de secretos. Se identificaron siete asignaciones literales con indicadores de datos simulados en los tests, no verificadas como credenciales reales. No se intentó utilizar ninguna credencial.

Comprobaciones adicionales:

- `.env.example`: `SUPABASE_URL` y `SUPABASE_PUBLISHABLE_KEY` sin valores.
- `.gitignore`: excluye `.env`, `.env.*` (exceptúa `.env.example`) y `.vercel/`.
- `src/supabase.mjs`: usa variables de entorno para la URL y la clave publicable.
- `src/sesion.mjs`: declara `HttpOnly`, `Secure` y `SameSite=Lax`.

### Alcance del historial

Se inspeccionaron los diffs textuales devueltos por GitHub para los ocho commits más recientes accesibles desde `dev` al momento de la revisión. Se aplicaron los patrones de formato de secretos antes señalados; no hubo coincidencias.

| Commit | Cambio |
| --- | --- |
| `d754c2e` | Merge PR #36 |
| `22ef2ce` | Merge PR #35 |
| `e5c119f` | Pruebas del panel por rol |
| `e1113d7` | Selección, bloqueo y gestiones |
| `635d596` | Antecedentes y trazabilidad |
| `bb80e4e` | Prioridades del panel |
| `74039d3` | Configuración Vercel |
| `ff59274` | Casos, bitácora IA y validación pendiente |

**Limitaciones:** búsqueda por patrones, no auditoría exhaustiva. No se inspeccionaron todos los archivos del repositorio, todas las ramas, todos los commits históricos, imágenes/binarios, objetos borrados, secretos en proveedores externos, variables privadas de Vercel/Supabase, ni credenciales de usuarios. No se confirma la ausencia absoluta de secretos. La revisión no prueba permisos efectivos ni sustituye P09-20, P09-22, P09-23 o P09-24.

## 3. Matriz de ejecución pendiente y respaldo disponible

Referencia: [plan de pruebas](https://github.com/felipeivan92/PROYECTOPOZOSAPP/blob/d754c2e85792283da24e6aef4f60684d0fbcd6b7/docs/pruebas.md). Los resultados automatizados son antecedentes, no se contabilizan como ejecuciones reales de los casos P09.

| Caso | Escenario | Evidencia / acción siguiente | Estado formal |
| --- | --- | --- | --- |
| P09-01 | Prioridades | Confirmar orden Alta, Media, Baja con cinco eventos en el panel. | Pendiente |
| P09-02 | Sin Alta | Probar conjunto sin Alta; filtro visual puede aportar evidencia parcial, no sustituye el conjunto. | Pendiente |
| P09-03 | Único evento | Probar conjunto de un evento aislado; prueba automatizada existente. No borrar eventos de producción. | Pendiente |
| P09-04 | Antecedentes completos | Seleccionar 7001 y comprobar código de obra, fecha, anomalía, valores y evidencia. | Pendiente |
| P09-05 | Información incompleta | Seleccionar 7005 y comprobar ausencia DGA claramente señalada. | Pendiente |
| P09-06 | Umbral exacto | Seleccionar 7003, valor y límite 0,600 L/s. | Pendiente |
| P09-07 | Sin respaldo | Seleccionar 7002, comprobar pendiente y registro deshabilitado. | Pendiente |
| P09-08 | API sin respaldo | Protocolo API: rechazo 409, confirmar ausencia de nuevo folio. | Pendiente |
| P09-09 | Respaldo parcial | Seleccionar 7005, confirmar bloqueo. | Pendiente |
| P09-10 | Registrar decisión | Crear gestión ficticia en 7001 con cuenta QA y conservar folio. | Pendiente |
| P09-11 | Comentario vacío | Protocolo API: rechazo 422 y ausencia de nuevo folio. | Pendiente |
| P09-12 | 300 caracteres | Protocolo API: registro válido; confirmar contenido íntegro al consultar. | Pendiente |
| P09-13 | Cierre | Supervisor cierra gestión nueva de prueba y se conserva trazabilidad. | Pendiente |
| P09-14 | Gestión ajena | Otra cuenta Analista no autorizada: 404, sin contenido protegido. | Pendiente |
| P09-15 | Anulación | Anular una gestión nueva y comprobar rechazo a reabrirla, sin alterar registros históricos. | Pendiente |
| P09-16 | Humo móvil | Ejecutar primero con cuenta Smoke nueva: inicio, prioridad, evidencia, registro, consulta, cierre de sesión. | Pendiente |
| P09-17 | Coherencia de límite | Contrastar datos ficticios con migración 003; no valida umbrales reales. | Pendiente |
| P09-18 | Evidencia insuficiente | Verificar estado pendiente y bloqueo para 7002/7005. | Pendiente |
| P09-19 | Sesgo de priorización | Verificar que 7004 (Baja) permanece disponible en listado completo. | Pendiente |
| P09-20 | Acceso no autorizado | Panel y API sin sesión, verificar denegación y ausencia de datos protegidos. | Pendiente |
| P09-21 | Personal de terreno | Simular comunicación de observación al analista por canal complementario; contrastar con stakeholder. | Pendiente |
| P09-22 | Rotura PS-01 | Panel redirige al login y API responde 401 sin sesión. | Pendiente |
| P09-23 | Rotura PS-02 | Propietario 200, otro Analista 404, Supervisor 200. | Pendiente |
| P09-24 | Rotura PS-03 | Supervisor intenta crear por API: 403, ausencia de nuevo folio. | Pendiente |
| P09-25 | Rotura PS-04 | Revisión acotada realizada (apartado 2). | Pendiente de aceptación del responsable |

**Orden operativo:** confirmar entorno y versión → P09-16 desde móvil → casos restantes → registrar hallazgos → correcciones MUST acordadas → repetir plan y conservar evidencias de regresión. Usar solo gestiones nuevas ficticias para pruebas de escritura y cambio de estado. No utilizar U01–U05 para QA.

## 4. P09-21 · Preparación del ejercicio de inclusión

El documento [ética](https://github.com/felipeivan92/PROYECTOPOZOSAPP/blob/d754c2e85792283da24e6aef4f60684d0fbcd6b7/docs/etica.md) exige mantener un canal operacional complementario para observaciones de terreno que no aparecen en los datos digitales. La pauta stakeholder contiene una pregunta específica sobre el tema. Como ejercicio propuesto, una persona simula comunicar al Analista una lectura física irregular no representada en el panel; el Analista explica cómo recibir el aviso, contrastar respaldo y mantener pendiente el caso si la información es insuficiente. Registrar el canal acordado, respuesta observada, fecha, responsable y evidencia anonimizada. No se ha ejecutado la simulación ni confirmado un canal operacional concreto.

## 5. Bloqueos y registro de incidencias

- Preview solicita una cuenta Vercel autorizada; esto es un bloqueo de acceso al entorno, no una falla funcional demostrada del MVP.
- La última comprobación de Supabase precede a la aplicación de la migración 003. Confirmar estado y autorización con Felipe.
- La rama de pruebas contiene el protocolo y registro de evidencia, pero aún no incorpora los últimos cambios funcionales. Sincronizar antes de cerrar el PR de pruebas, sin sobrescribir evidencias.
- No se crean Issues de defectos funcionales sin reproducir el problema en la versión evaluada. Registrar hallazgos reales según los seis campos definidos en el plan.
- No se registran resultados falsos de aprobación, ni se reutilizan evidencias del Avance 8 como nuevas ejecuciones.

## 6. Resultado de la preparación

| Indicador | Resultado |
| --- | ---: |
| Pruebas automatizadas verificadas | 66/66 |
| Archivos inspeccionados en revisión acotada | 30 |
| Diffs de commits inspeccionados | 8 |
| Casos P09 formalmente cerrados en esta revisión | 0/25 |
| Caso con revisión técnica específica disponible | P09-25 |
| Casos funcionales pendientes | 24 |

La evidencia técnica puede integrarse en la rama `avance9/pruebas-mvp` sin alterar los registros anteriores. El responsable deberá revisar y aceptar el alcance de P09-25 antes de actualizar el resultado formal del plan. No se ha realizado ningún cambio remoto ni escritura en la base de datos durante esta revisión.
