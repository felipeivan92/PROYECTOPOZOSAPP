# Evidencias de pruebas del MVP · Avance 9

Proyecto: Aqua Trace — Equipo 7  
Área: pruebas del MVP  
Responsable y ejecutor del panel/API: Edgar Romero.  
Apoyo de IA: revisión técnica, contraste SQL de solo lectura y consolidación documental.

## 1. Registro de ejecución

| Dato | Valor |
| --- | --- |
| Rama de trabajo | `avance9/pruebas-mvp` |
| Commit de base documental | `1fbbb47` |
| Commit funcional evaluado | `e5c119f6943c616f1c04de4b1e92cada33792e2e` |
| Integración inicial | PR #36, `d754c2e` en dev |
| Despliegue evaluado | [Preview de evaluación](https://proyecto-pozos-dvb58dxeo-proyecto-pozos.vercel.app) |
| Fecha | 12–13 de diciembre de 2026, Chile |
| Ejecutor efectivo | Edgar Romero; IA para comprobaciones técnicas |
| Dispositivo y navegador | Android y computador, navegador Chromium/Brave; versiones exactas no registradas |
| Datos | Cinco eventos ficticios; migración SQL 003 aplicada |
| Roles | Analista Smoke, otro Analista, Supervisor y sesión cerrada |

## 2. Orden de ejecución

Se identificó el despliegue, se realizó la prueba de humo P09-16, se ejecutaron las comprobaciones visuales y API por bloques y se contrastaron registros y restricciones con Supabase. P09-21 se abordó mediante simulación y P09-25 mediante revisión técnica acotada. Los escenarios originales P09-02 y P09-03 se abordaron mediante filtros y pruebas automatizadas complementarias, sin alterar la fuente compartida. Las cuentas U01–U05 se reservaron para participantes externos.

## 3. Nomenclatura de evidencias

- Primera ejecución: `P09-01_01.png`, etc. Las capturas de humo conservan sus nombres originales con extensión `.png.jpeg`.
- Regresión: `REG01_P09-01_01.png`, etc., si corresponde una nueva ronda.
- Una captura puede respaldar varios casos sin duplicar su contenido.
- Conservar solo datos ficticios. No incluir contraseñas, tokens, cookies, datos personales ni grabaciones de participantes.

## 4. Estado inicial y resultado de la primera ejecución

| Indicador | Inicial | Primera ejecución |
| --- | ---: | ---: |
| Casos planificados | 25 | 25 |
| Casos abordados | 0 | 25 |
| Satisfactorios dentro del alcance ejecutado | 0 | 22 |
| Parciales | 0 | 2 |
| Revisión pendiente de aceptación | 0 | 1 |
| Fallas funcionales confirmadas | 0 | 0 |
| Pendientes sin abordar | 25 | 0 |

P09-21 es satisfactoria como simulación, pendiente de contraste organizacional con stakeholder. P09-02 y P09-03 conservan limitaciones. P09-25 requiere aceptación expresa del alcance. No se declara 25/25 aprobadas ni regresión ejecutada.

## 5. Registro de evidencias

[Plan de pruebas](../../../pruebas.md) · [Informe de resultados individuales y contraste SQL](resultados-ejecucion.md) · [Protocolo API](protocolo-api.md).

| Caso(s) | Archivos |
| --- | --- |
| P09-01, 19 | [Listado](P09-01_01.png) |
| P09-02 | [Filtro Media](P09-02_01.png) |
| P09-03, 19 | [Filtro Baja](P09-03_01.png), [selección 7004](P09-03_02.png) |
| P09-04, 17 | [Antecedentes 7001](P09-04_01.png) |
| P09-05, 09, 18 | [Respaldo parcial 7005](P09-05_01.png) |
| P09-06 | [Umbral 7003](P09-06_01.png) |
| P09-07, 18 | [Bloqueo 7002](P09-07_01.png) |
| P09-08, 11, 12, 23 | [API bloque 1](P09-API_01.png), [comentario vacío en UI](P09-11_01.png) |
| P09-10, 16 | [Eventos móvil](P09-16_01.png.jpeg), [formulario](P09-16_02.png.jpeg), [consulta y folio](P09-16_04.png.jpeg), [retorno al login](P09-16_05.png.jpeg) |
| P09-13 | [Cierre](P09-13_01.png) |
| P09-14, 23 | [Consulta ajena](P09-API_02.png) |
| P09-15 | [Anulación](P09-15_01.png), [rechazo de reapertura](P09-15_02.png) |
| P09-20, 22 | [Login](P09-22_01.png), [HTTP 401](P09-22_02.png) |
| P09-21 | [Simulación de terreno](P09-21_01.png) |
| P09-23, 24 | [API Supervisor](P09-API_03.png) |
| P09-25 | [Captura de informe](P09-25_01.png), [revisión técnica](P09_revision_tecnica_previa.md) |

Inventario verificado en commit `3bf70b1`: 25 archivos de imagen, 24 contenidos distintos; 23 contenidos definitivos al excluir `PRE_P09-04_01.png`. `P09-16_03.png.jpeg` y `P09-16_04.png.jpeg` tienen el mismo blob Git y muestran la gestión registrada; no son dos evidencias distintas. No se dispone de una captura independiente del aviso de creación. El folio, listado y SQL respaldan la persistencia. Se revisaron las imágenes 02–05 de humo y la captura de cierre P09-13 en GitHub. No se declara inspección visual de todos los archivos nuevamente.

## 6. Revisión técnica previa y automatización

- [Workflow PR #34](https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/49027238124): 56/56 aprobadas en preparación (antecedente).
- [Workflow #50](https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/49053372606): 66/66 aprobadas, sin fallas ni omisiones, en la integración inicial del MVP.
- [Revisión técnica previa](P09_revision_tecnica_previa.md): 30 archivos y ocho commits recientes; sin secretos reales detectados dentro de ese alcance. No es una auditoría exhaustiva.
- [PR de integración #36](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/36).

## 7. Hallazgos y cierre

H01: el comentario de 300 caracteres ensancha la tabla y desplaza las acciones del Supervisor fuera de la zona visible; las operaciones se completaron mediante desplazamiento horizontal y reducción del zoom. Pendiente de registro y clasificación por el equipo. H02: error inicial de carga de eventos recuperado; causa no confirmada.

El cierre definitivo requiere resolver o aceptar explícitamente las limitaciones, clasificar H01 y repetir el plan si se incorporan correcciones MUST. Conservar esta primera ejecución. Integrar mediante PR hacia `avance9/validacion-mvp`, no directamente a main.
