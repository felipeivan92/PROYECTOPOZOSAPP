# Resultados de ejecución inicial del MVP · Avance 9

Proyecto: Aqua Trace — Equipo 7  
Responsable de pruebas y ejecutor del panel/API: Edgar Romero.  
Apoyo de IA: revisión de capturas, consultas SQL de solo lectura, revisión de código y preparación de este registro.  
Fecha: 12–13 de diciembre de 2026, hora de Chile.  
Versión desplegada evaluada: `e5c119f6943c616f1c04de4b1e92cada33792e2e` (rama `avance9/flujo-principal`).  
Integración en dev: `d754c2e85792283da24e6aef4f60684d0fbcd6b7`, PR #36.  
Despliegue de evaluación: https://proyecto-pozos-dvb58dxeo-proyecto-pozos.vercel.app (Preview protegido; se accedió mediante autorización de Vercel).  
Entorno de datos: Supabase, migración 003 aplicada; cinco eventos ficticios.  
Dispositivos: teléfono Android y computador con navegador Chromium/Brave según las capturas; versiones exactas no registradas.  
Roles: Analista Smoke, otro Analista y Supervisor, más sesión cerrada. Se reutilizó Smoke después de la prueba de humo, sin utilizar las cuentas de participantes.

## 1. Resumen

| Indicador | Resultado |
| --- | ---: |
| Casos planificados y abordados con evidencia | 25 |
| Satisfactorios dentro del alcance ejecutado (incluye P09-21 en simulación) | 22 |
| Parciales (P09-02, P09-03) | 2 |
| Revisión satisfactoria acotada pendiente de aceptación (P09-25) | 1 |
| Fallas funcionales confirmadas en los casos ejecutados | 0 |
| Pruebas automatizadas aprobadas, complementarias | 66/66 |

No se declara 25/25 aprobadas: dos escenarios no se reprodujeron literalmente sobre la fuente de datos desplegada y una revisión requiere aceptación humana. La ejecución inicial no equivale a regresión posterior a cambios MUST ni a validación externa con usuarios.

## 2. Matriz de resultados

Los nombres de las capturas se indican sin extensión para permitir PNG o WebP según el formato real guardado. Comprobar su presencia al subirlas. No cambiar la extensión sin convertir el archivo. Los nombres compartidos entre casos corresponden a una sola evidencia reutilizada.

| Caso | Resultado observado | Estado | Evidencia (nombre base) |
| --- | --- | --- | --- |
| P09-01 | Cinco eventos en orden Alta, Alta, Media, Media, Baja (7001, 7002, 7003, 7005, 7004). | Satisfactorio | P09-01_01 |
| P09-02 | Filtro Media muestra 7003 y 7005, sin altas visibles; el conjunto original sí contiene altas. | Parcial | P09-02_01; test de ordenación |
| P09-03 | Filtro Baja muestra 7004 y su selección conserva la prioridad. La fuente original tiene cinco eventos. | Parcial | P09-03_01, P09-03_02; test de ordenación |
| P09-04 | 7001 muestra código de obra, fecha, tipo, prioridad, valor, límite, DGA, LI-COR y respaldo suficiente. | Satisfactorio | P09-04_01 |
| P09-05 | 7005 muestra explícitamente lectura DGA no disponible. | Satisfactorio | P09-05_01 |
| P09-06 | 7003 muestra medición y límite iguales a 0,60 L/s; requiere revisión del criterio. | Satisfactorio | P09-06_01 |
| P09-07 | 7002 queda Pendiente, con antecedentes no disponibles, aviso y guardado deshabilitado. | Satisfactorio | P09-07_01 |
| P09-08 | POST de 7002 devuelve 409; consulta posterior 404. SQL no encuentra registros con prefijo de folio visible 0354d. | Satisfactorio | P09-API_01 |
| P09-09 | 7005 queda bloqueado pese a tener respaldo parcial. | Satisfactorio | P09-05_01 |
| P09-10 | Registro válido de 7001 durante humo: folio generado, estado Registrada, persistencia comprobada. | Satisfactorio | P09-16_02, P09-16_04 (03 duplicada) |
| P09-11 | Formulario exige comentario; API responde 422, consulta 404 y SQL confirma ausencia del folio. | Satisfactorio | P09-11_01, P09-API_01 |
| P09-12 | API responde 201, consulta 200; exactamente 300 caracteres sin truncamiento, verificados por SQL. | Satisfactorio | P09-API_01 |
| P09-13 | Supervisor cierra la gestión ficticia P09-12; SQL confirma estado Cerrada, folio y 300 caracteres conservados. Captura P09-13_01 revisada en GitHub: muestra Gestión actualizada y estado Cerrada; el folio se contrasta con SQL. | Satisfactorio | P09-13_01; verificación SQL |
| P09-14 | Otro Analista obtiene HTTP 404 al consultar folio Smoke; no se expone gestión. | Satisfactorio | P09-API_02 |
| P09-15 | Gestión P09-12 anulada; intento de reabrir devuelve 409; consulta posterior conserva estado Anulada y contenido íntegro. | Satisfactorio | P09-15_01, P09-15_02 |
| P09-16 | Cuenta Smoke nueva, cinco eventos desde teléfono, gestión creada y consultada, persistencia comprobada y retorno a inicio de sesión. | Satisfactorio | P09-16_01, P09-16_02, P09-16_04, P09-16_05 (03 duplicada) |
| P09-17 | Valores de los cinco eventos en SQL coinciden con migración 003; capturas de 7001, 7003, 7004 y 7005 corroboran los valores disponibles y 7002 muestra ausencia. | Satisfactorio | P09-04_01, P09-06_01, P09-03_02, P09-05_01, P09-07_01 |
| P09-18 | 7002/7005 permanecen pendientes y no permiten gestionar sin respaldo. | Satisfactorio | P09-07_01, P09-05_01 |
| P09-19 | Evento de prioridad Baja permanece visible y seleccionable. | Satisfactorio | P09-01_01, P09-03_02 |
| P09-20 | Sin sesión, panel conduce a login y API responde 401 sin datos de gestiones. | Satisfactorio | P09-22_01, P09-22_02 |
| P09-21 | Simulación: aviso telefónico, foto por WhatsApp, formalización por correo, contacto con responsable y preparación de ticket. | Satisfactorio en simulación | P09-21_01 |
| P09-22 | Panel privado redirige a login; API devuelve 401 y no expone gestiones. | Satisfactorio | P09-22_01, P09-22_02 |
| P09-23 | Consulta del propietario 200, otro Analista 404 sin datos y Supervisor 200 para el mismo folio ficticio. | Satisfactorio | P09-API_01, P09-API_02, P09-API_03 |
| P09-24 | POST como Supervisor devuelve 403; consulta 404; SQL confirma que el folio prohibido no existe. | Satisfactorio | P09-API_03 |
| P09-25 | Revisión de 30 archivos y ocho commits recientes no identifica secretos reales en el alcance inspeccionado. | Pendiente de aceptación del alcance | P09-25_01; [informe técnico](P09_revision_tecnica_previa.md) |

## 3. Contraste técnico

- [Workflow #50: 66 pruebas automatizadas aprobadas](https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/49053372606), sin fallas ni omisiones. Las pruebas son complementarias al ensayo desplegado.
- [Test de priorización](https://github.com/felipeivan92/PROYECTOPOZOSAPP/blob/e5c119f6943c616f1c04de4b1e92cada33792e2e/src/eventos-ui.test.mjs): comprueba la ordenación de conjuntos sin prioridad alta y de un único elemento. No sustituye la ejecución literal de P09-02/P09-03 con una fuente desplegada distinta.
- Cinco eventos (7001–7005) y ocho columnas MVP; las cinco políticas RLS de perfil, evento y gestión fueron inspeccionadas. Las tres tablas tienen RLS habilitado. El rol anónimo no tiene SELECT, DELETE ni TRUNCATE sobre ellas; authenticated tampoco tiene DELETE ni TRUNCATE. Ocho restricciones CHECK revisadas y validadas.
- P09-16/P09-10: folio ficticio `fadff374-13d0-4944-a59e-4a7d67bd0fdf`, evento 7001, Validar evento / Sin ticket, estado Registrada, comentario de 80 caracteres, creado el 12/12/2026 a las 23:59:27 hora Chile. Se reutiliza la evidencia sin duplicar el registro. Se revisaron en GitHub la captura del formulario (02), el listado con folio y estado (03 y 04, archivos idénticos) y el inicio de sesión (05). No hay una captura independiente de la notificación de creación; el listado y SQL acreditan la persistencia.
- P09-12/P09-13/P09-15: folio ficticio `6b599e98-2c55-46da-b8d3-59f3bad91ed8`, evento 7001, Validar evento / Ticket requerido, comentario de 300 caracteres. Cierre verificado a las 00:33:05 y anulación a las 00:37:13 del 13/12/2026 (Chile). Motivo: Fin de prueba ficticia Avance 9. El intento posterior de reabrir fue rechazado, sin cambios según la comparación de la API.
- P09-11: folio `6b7ecdea-5e0d-4112-b981-d957f233d64e`, ausencia confirmada por SQL.
- P09-24: folio `30639371-718c-490f-ba5a-f208663c8382`, ausencia confirmada por SQL.
- P09-08: solo se distingue el prefijo 0354d en la captura; se comprobó que ningún registro coincide con ese prefijo. No se afirma haber recuperado el UUID completo.
- Las consultas de IA fueron de solo lectura. Los registros ficticios fueron creados y actualizados por Edgar desde la aplicación/API, no mediante escrituras administrativas SQL.

## 4. Hallazgos y limitaciones

### H01 — Dificultad de navegación horizontal en la tabla de gestiones

1. Título: un comentario largo desplaza los controles de cierre/anulación fuera del área visible.
2. Dónde: tabla Gestiones registradas, computador con rol Supervisor; también se observó desplazamiento horizontal en teléfono.
3. Pasos: consultar gestión ficticia con comentario de 300 caracteres; revisar la tabla; buscar la columna Acciones.
4. Esperado: localizar los controles sin dificultad. Obtenido: fue necesario desplazamiento horizontal y reducir zoom; el cierre y la anulación se pudieron completar.
5. Evidencia: P09-API_01 (creación del registro largo), P09-15_01 y P09-15_02 (tabla desplazada); P09-16_04 (tabla móvil).
6. Estado: observado, pendiente de clasificación por el equipo. No bloqueó el recorrido. Proponer ajuste de salto de línea/ancho de columnas y evaluar prioridad MoSCoW; no declarar un Issue creado si aún no existe.

### H02 — Error inicial de carga de eventos

El primer acceso al Preview mostró error de carga. Tras la habilitación del esquema y actualización del panel se visualizaron los cinco eventos. El momento exacto de la migración respecto del primer acceso no está acreditado aquí. No se constató una falla persistente después de recuperar la carga; no atribuir una causa definitiva sin registros adicionales.

### Alcance pendiente

- P09-02/P09-03: decidir con el equipo si acepta evidencia visual por filtros más automatización o exige repetir con fixtures separados. No alterar los eventos compartidos ni sus gestiones para fabricar dichos escenarios.
- P09-21: contrastar el procedimiento propuesto con el stakeholder. No hubo una intervención operacional ni un ticket real.
- P09-25: obtener aceptación expresa del responsable y dejar constancia de que el examen no cubre todo el historial ni los secretos externos al repositorio.
- P09-13 y las capturas de humo 02–05 fueron revisadas en GitHub. Las imágenes 03 y 04 son idénticas (SHA de blob e7b054c0b8052e3319e9088f9b3a4f288500be7e), ambas muestran la consulta de la gestión, no una notificación separada. No se contabilizan dos veces. Los cinco archivos de humo conservan la extensión real `.png.jpeg`. La captura `PRE_P09-04_01.png` pertenece a la preparación y queda excluida del resultado definitivo.
- Tras cambios MUST, repetir el plan sobre la nueva versión y conservar evidencia de regresión; si no hay cambios, documentar esa decisión. No declarar regresión realizada en esta ronda.

## 5. Integración documental

Las capturas y el registro inicial se encuentran en `docs/evidencias/AVANCE 9/PRUEBAS MVP/` de `avance9/pruebas-mvp` (commit de verificación 3bf70b1). Se verificaron 25 archivos de imagen, de los cuales uno es preliminar y uno duplica el contenido de otro; 23 evidencias definitivas distintas por contenido y cuatro documentos. Abrir PR hacia `avance9/validacion-mvp`, sin publicar directamente en main. La aceptación de P09-25, clasificación del hallazgo H01 y decisiones sobre escenarios parciales y regresión corresponden al equipo.
