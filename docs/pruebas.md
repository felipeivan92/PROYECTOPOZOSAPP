# Plan de pruebas del MVP · Aqua Trace

**Proyecto:** Aqua Trace\
**Equipo:** 7\
**Avance:** 9\
**Fecha de preparación:** 12 de diciembre de 2026\
**Estado:** Primera ejecución documentada (12–13 de diciembre de 2026); limitaciones y decisiones de cierre pendientes.

## 1. Objetivo

Verificar que el MVP de Aqua Trace permita completar el flujo principal definido en las historias de usuario del Avance 4, antes de iniciar las sesiones de validación con usuarios y stakeholders.

El plan considera el trabajo desarrollado durante la prueba de concepto del Avance 7 y el robustecimiento funcional y de seguridad del Avance 8.

## 2. Alcance del MVP

El flujo principal comprende:

1. Identificar una anomalía priorizada.
2. Revisar sus antecedentes y evidencia.
3. Determinar si existe respaldo suficiente.
4. Registrar la decisión del analista.
5. Consultar la gestión y su estado actualizado.

Se utilizarán cuentas autorizadas y datos ficticios.

Quedan fuera del alcance de esta versión:

- Conexión directa con plataformas DGA y LI-COR.
- Procesamiento automático de datos operacionales.
- Detección automática de nuevas anomalías.
- Emisión de tickets hacia sistemas externos.
- Uso de información operacional real.

## 3. Identificación del entorno

| Parámetro | Valor |
| --- | --- |
| Aplicación | Aqua Trace |
| Dirección habitual | https://proyecto-pozos-app.vercel.app |
| Despliegue evaluado | https://proyecto-pozos-dvb58dxeo-proyecto-pozos.vercel.app (Preview autorizado) |
| Rama de trabajo | avance9/validacion-mvp |
| Rama de pruebas | avance9/pruebas-mvp |
| Rama de integración | dev |
| Rama de producción | main |
| Commit de referencia del Avance 8 | cb4e7e0 |
| Commit del MVP evaluado | e5c119f6943c616f1c04de4b1e92cada33792e2e |
| Integración inicial en dev | d754c2e, PR #36 |
| Base de datos | Supabase, migración 003 aplicada |
| Fecha de ejecución | 12–13 de diciembre de 2026 (Chile) |
| Ejecutor | Edgar Romero; apoyo de IA en contraste técnico y documentación |

## 4. Criterios de aceptación

| Código | Historia | Criterio |
| --- | --- | --- |
| CA-01 | HU-02 | Visualizar las anomalías priorizadas e identificar cuál requiere atención primero. |
| CA-02 | HU-01 | Consultar los antecedentes, valores, criterios de detección y comparación de evidencia DGA y LI-COR. |
| CA-03 | HU-01 | Reconocer eventos sin respaldo suficiente y mantenerlos pendientes sin permitir su gestión. |
| CA-04 | HU-03 | Registrar una acción, resultado y comentario válidos, asociados al evento y al usuario autorizado. |
| CA-05 | HU-04 | Consultar la gestión, su respaldo asociado y su estado actualizado. |

Estos criterios operacionalizan las historias de usuario del flujo principal y deberán ser revisados por el equipo.

## 5. Plan de pruebas

Cada criterio contempla tres casos: flujo completo, camino alternativo o de error y caso límite. Los estados de esta tabla corresponden a la primera ejecución. El [informe de resultados](evidencias/AVANCE%209/PRUEBAS%20MVP/resultados-ejecucion.md) documenta evidencia, resultado observado y límites por caso.

### CA-01 · Visualización de anomalías priorizadas

| Elemento evaluado | Situación inicial y acción | Resultado esperado observable | Estado |
| --- | --- | --- | --- |
| P09-01 · Flujo completo | Iniciar sesión como Analista y consultar eventos con distintas prioridades. | Se identifican los eventos y su prioridad, permitiendo reconocer cuál requiere atención primero. | Satisfactorio |
| P09-02 · Camino alternativo | Consultar eventos cuando no existen anomalías de prioridad alta. | Se visualizan los eventos disponibles sin atribuirles una prioridad incorrecta. | Parcial: filtro y test automatizado; fuente original contiene altas |
| P09-03 · Caso límite | Consultar un conjunto de prueba que contiene un único evento. | El evento conserva su prioridad y puede seleccionarse correctamente. | Parcial: filtro y test automatizado; fuente original contiene cinco eventos |

### CA-02 · Revisión de antecedentes

| Elemento evaluado | Situación inicial y acción | Resultado esperado observable | Estado |
| --- | --- | --- | --- |
| P09-04 · Flujo completo | Seleccionar un evento ficticio con respaldo suficiente. | Se muestran código de obra, fecha, valor medido, límite o criterio, tipo de anomalía y comparación de evidencia DGA y LI-COR. | Satisfactorio |
| P09-05 · Camino de error | Seleccionar un evento con información incompleta. | Se identifica qué antecedente falta, sin mostrar datos inexistentes como válidos. | Satisfactorio |
| P09-06 · Caso límite | Consultar un evento ficticio cuyo valor coincide con el límite establecido. | Se muestran el valor y el límite sin alterar el criterio de evaluación definido. | Satisfactorio |

### CA-03 · Evento sin respaldo suficiente

| Elemento evaluado | Situación inicial y acción | Resultado esperado observable | Estado |
| --- | --- | --- | --- |
| P09-07 · Flujo completo | Seleccionar el evento 7002, sin respaldo suficiente. | El evento permanece pendiente y la aplicación informa que se requieren antecedentes adicionales. | Satisfactorio |
| P09-08 · Camino de error | Intentar registrar una gestión para el evento 7002 mediante una solicitud autenticada a la API. | El servidor rechaza la operación y no almacena una gestión inválida. | Satisfactorio; HTTP 409/404, SQL por prefijo visible del folio |
| P09-09 · Caso límite | Seleccionar un evento ficticio que dispone de respaldo parcial, pero carece de un antecedente indispensable. | Se mantiene bloqueado el registro de la gestión mientras el respaldo sea insuficiente. | Satisfactorio |

### CA-04 · Registro de una gestión

| Elemento evaluado | Situación inicial y acción | Resultado esperado observable | Estado |
| --- | --- | --- | --- |
| P09-10 · Flujo completo | Seleccionar el evento 7001 como Analista y registrar una acción, resultado y comentario válidos. | La aplicación confirma el registro, genera un folio y almacena la gestión con estado Registrada. | Satisfactorio; gestión Smoke, listado y SQL; sin captura independiente del aviso |
| P09-11 · Camino de error | Intentar registrar una gestión con comentario vacío. | La operación es rechazada y no se crea un registro inválido. | Satisfactorio |
| P09-12 · Caso límite | Registrar una gestión con un comentario válido de exactamente 300 caracteres. | La gestión es aceptada sin truncar el comentario. | Satisfactorio |

### CA-05 · Consulta y trazabilidad

| Elemento evaluado | Situación inicial y acción | Resultado esperado observable | Estado |
| --- | --- | --- | --- |
| P09-13 · Flujo completo | Consultar una gestión registrada y efectuar su cierre mediante el rol Supervisor. | Se conserva el folio, evento, decisión y respaldo asociado, mostrando el estado actualizado. | Satisfactorio |
| P09-14 · Camino de error | Intentar consultar una gestión ajena mediante una cuenta Analista sin autorización. | Se rechaza el acceso al registro sin revelar su contenido. | Satisfactorio |
| P09-15 · Caso límite | Intentar modificar una gestión previamente anulada. | La operación es rechazada y el registro conserva su información y estado Anulada. | Satisfactorio |

### 5.6. Prueba de humo de punta a punta

| Elemento evaluado | Situación inicial y acción | Resultado esperado observable | Estado |
| --- | --- | --- | --- |
| P09-16 · Flujo principal completo | Desde un teléfono, ingresar a la versión desplegada con una cuenta Analista recién creada y sin gestiones previas. Identificar un evento priorizado, revisar su evidencia, registrar una decisión, consultar la gestión y cerrar sesión. | El usuario completa el recorrido, visualiza el folio y la gestión registrada, y vuelve al inicio de sesión sin errores bloqueantes. | Satisfactorio |

Si la prueba de humo falla, se deberá corregir el problema y volver a desplegar antes de continuar con las pruebas restantes.

### 5.7. Riesgos éticos del Avance 5

Los siguientes casos derivan de la matriz de riesgos documentada en docs/etica.md.

| Elemento evaluado | Situación inicial y acción | Resultado esperado observable | Estado |
| --- | --- | --- | --- |
| P09-17 · Límite o regla incorrecta | Comparar los valores y límites ficticios del evento con los antecedentes de prueba definidos por el equipo. | Los valores, límites y criterios mostrados coinciden con los antecedentes de referencia del escenario ficticio. | Satisfactorio |
| P09-18 · Evidencia insuficiente | Seleccionar un evento con antecedentes insuficientes. | Se muestra el estado Pendiente y se impide registrar una gestión sin respaldo suficiente. | Satisfactorio |
| P09-19 · Sesgo de priorización | Consultar eventos de diferentes prioridades. | Todos los eventos permanecen disponibles para revisión, incluidos los de menor prioridad. | Satisfactorio |
| P09-20 · Acceso no autorizado | Intentar ingresar al panel y consultar gestiones sin una sesión autorizada. | El acceso se rechaza sin exponer información protegida. | Satisfactorio |
| P09-21 · Exclusión del personal de terreno | Simular una observación de terreno que no aparece en los datos digitales y revisar el procedimiento complementario. | Se identifica cómo comunicar la observación al Analista sin depender exclusivamente de la plataforma. | Satisfactorio en simulación |

P09-17 verifica la coherencia de los datos ficticios, no la validez de umbrales operacionales reales. P09-21 corresponde a una verificación del proceso complementario. Se realizó un contraste hipotético mediante IA, documentado en la sección 15. La validación organizacional efectiva permanece pendiente.

### 5.8. Pruebas de rotura del Avance 8

Se recuperan las pruebas independientes PS-01, PS-02, PS-03 y PS-04 documentadas en docs/permisos.md.

| Elemento evaluado | Situación inicial y acción | Resultado esperado observable | Estado |
| --- | --- | --- | --- |
| P09-22 · PS-01 | Intentar acceder al panel y a la API sin autenticación. | El panel redirige al inicio de sesión y la API responde HTTP 401. | Satisfactorio |
| P09-23 · PS-02 | Consultar una gestión propia y luego intentar acceder desde otra cuenta Analista. Comprobar también el acceso como Supervisor. | El propietario y el Supervisor autorizado pueden consultar el registro. El otro Analista recibe una respuesta HTTP 404. | Satisfactorio |
| P09-24 · PS-03 | Intentar registrar una gestión utilizando una cuenta Supervisor mediante la API. | La operación es rechazada con HTTP 403 y no se almacena una gestión no autorizada. | Satisfactorio |
| P09-25 · PS-04 | Revisar el código, la configuración y el historial Git dentro del alcance definido para identificar posibles secretos expuestos. | No se identifican credenciales secretas reales en el alcance inspeccionado. Se documenta la cobertura efectiva de la revisión. | Revisión acotada satisfactoria, aceptada por el responsable de integración. Véase sección 12. |


Los resultados anteriores del Avance 8 constituyen antecedentes y no se contabilizan como nuevas ejecuciones del Avance 9.

La revisión de credenciales deberá indicar expresamente sus limitaciones y no constituye una auditoría exhaustiva de seguridad.

## 6. Definición de terminado

Antes de realizar las sesiones con usuarios se deberán comprobar las siguientes condiciones. Estado de la primera ejecución (no equivale a aprobación definitiva del equipo):

- [x] Historias del flujo principal operativas.
- [ ] Criterios de aceptación satisfechos en su totalidad: cobertura alternativa de P09-02 y P09-03 aceptada por el responsable de integración, conservando las limitaciones de ejecución descritas en la sección 11.
- [ ] Plan de pruebas ejecutado y cerrado sin reservas: primera ronda aceptada con limitaciones documentadas. Pendiente cierre definitivo y verificación complementaria de seguridad.
- [x] Estados de carga gestionados: comprobación visual satisfactoria mediante conexiones simuladas 3G y Slow 4G. Se verificaron los mensajes de espera, la deshabilitación temporal de los botones de actualización y la recuperación del panel. Evidencias A9-19, A9-20 y A9-21.
- [x] Estados de error gestionados en los rechazos comprobados.
- [x] Permisos verificados en las sesiones ensayadas.
- [x] Despliegue de evaluación operativo.
- [x] Ausencia de fallas que bloqueen el flujo principal en la ronda ejecutada.
- [x] Cinco cuentas de participantes creadas, activas, confirmadas y con rol Analista. Verificación realizada el 13 de diciembre de 2026. El estado inicial de cada sesión deberá confirmarse con Pablo.
- [x] Datos ficticios disponibles.
- [x] Versión de evaluación identificada.

## 7. Registro de fallas

Cada falla detectada durante la ejecución del plan será registrada mediante un Issue en GitHub, utilizando la ficha de hallazgo establecida en el curso.

### Formato de Issue para reportar fallas

Cada falla deberá reproducirse antes de registrarse.

La ficha contendrá los siguientes seis campos:

1. Título: descripción de qué falla, en una línea.
2. Dónde: pantalla, equipo o teléfono utilizado.
3. Pasos: secuencia numerada para reproducir la falla.
4. Resultado: comportamiento esperado y obtenido.
5. Evidencia: captura de pantalla o video corto.
6. Estado: abierto, en corrección o cerrado y verificado.

Como información complementaria se identificará el caso de prueba, la versión evaluada y el responsable de verificar la corrección.

Después de cada corrección se volverá a ejecutar el plan de pruebas para comprobar que las funcionalidades existentes continúan operativas. Las ejecuciones anteriores deberán conservarse como respaldo de la regresión.

| Issue | Caso asociado | Falla observada | Estado |
| --- | --- | --- | --- |
| [#39 - H01](https://github.com/felipeivan92/PROYECTOPOZOSAPP/issues/39) | P09-12, 13, 15, 16 | Comentario largo desplaza columnas y acciones; cierre/anulación completados con desplazamiento y zoom. | Abierto, pendiente de priorización |
| Sin Issue confirmado (H02) | Acceso inicial al MVP | Error inicial de carga, recuperado tras actualización y habilitación; causa no acreditada. | No persistente en la ronda |

Las fallas se clasificarán como corrección inmediata, pendiente o limitación conocida. La clasificación será revisada por el equipo antes de decidir las acciones correspondientes. Véase la ficha H01 del [informe](evidencias/AVANCE%209/PRUEBAS%20MVP/resultados-ejecucion.md#4-hallazgos-y-limitaciones).

## 8. Resultados de ejecución

| Indicador | Resultado |
| --- | ---: |
| Historias de usuario consideradas | 4 |
| Criterios de aceptación propuestos | 5 |
| Casos de prueba planificados | 25 |
| Casos abordados con evidencia total o parcial | 25 |
| Casos satisfactorios dentro del alcance ejecutado (incluye una simulación) | 22 |
| Casos parciales | 2 |
| Revisión técnica pendiente de aceptación en la primera ejecución (aceptada posteriormente) | 1 |
| Fallas funcionales confirmadas en los casos ejecutados | 0 |
| Casos sin abordar | 0 |
| Pruebas automatizadas complementarias | 66/66 |

No se declara 25/25 aprobados sin reservas. La cobertura alternativa de P09-02 y P09-03 fue aceptada en la sección 11 y el alcance de P09-25 en la sección 12. Se mantiene pendiente la verificación complementaria de credenciales, el contraste de P09-21 con el stakeholder y la priorización de H01. La regresión deberá ejecutarse después de las modificaciones MUST.


Evidencias: [índice](evidencias/AVANCE%209/PRUEBAS%20MVP/README.md), [resultados detallados](evidencias/AVANCE%209/PRUEBAS%20MVP/resultados-ejecucion.md), [workflow #50](https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/49053372606).

## 9. Documentación relacionada

- [Historias de usuario del Avance 4](historias.md)
- [Diseño de prueba de usuarios](prueba-usuarios.md)
- [Pauta de validación](pauta-validacion.md)
- [Arquitectura de la prueba de concepto](arquitectura-poc-avance7.md)
- [Robustecimiento funcional](robustecimiento.md)
- [Seguridad y permisos](permisos.md)
- [Validación de producción del Avance 8](validacion_produccion.md)

## 10. Consideraciones

Las pruebas técnicas del Avance 8 se conservan como antecedentes del desarrollo.

El presente plan deberá ejecutarse antes de las sesiones con usuarios del Avance 9. No se modificarán las funcionalidades entre una sesión de usuario y otra. Las grabaciones, consentimientos e información identificable de los participantes no serán incorporados al repositorio.

## 11. Aceptación de cobertura alternativa

**Fecha:** 13 de diciembre de 2026.
**Responsable de integración:** Felipe Hernández.

Se acepta la cobertura alternativa de los casos
P09-02 y P09-03 para continuar con la preparación
de la validación del MVP.

| Caso | Evidencia visual | Evidencia automatizada | Decisión |
| --- | --- | --- | --- |
| P09-02 | P09-02_01.png | Conjunto sin eventos de prioridad Alta | Cobertura alternativa aceptada |
| P09-03 | P09-03_01.png y P09-03_02.png | Conjunto con un único evento | Cobertura alternativa aceptada |

Las pruebas automatizadas se encuentran en
src/eventos-ui.test.mjs, líneas 12 y 13.

La decisión considera la cobertura combinada
de las pruebas visuales y automatizadas.

No se modificará la fuente de datos compartida
ni se eliminarán eventos o gestiones para
reproducir estos escenarios.

Se mantienen las siguientes limitaciones:

- Los escenarios originales no fueron reproducidos
  íntegramente en el entorno desplegado.
- Los resultados de la primera ejecución
  permanecen clasificados como parciales.
- La aceptación permite avanzar con reservas
  y no equivale a declarar 25 de 25 casos aprobados.

La decisión deberá comunicarse al equipo
y conservarse como antecedente de la evaluación.

## 12. Aceptación de la revisión de seguridad P09-25

**Fecha:** 13 de diciembre de 2026.
**Responsable de integración:** Felipe Hernández.

Se acepta el resultado satisfactorio de P09-25
exclusivamente dentro del alcance inspeccionado
en la revisión técnica realizada por Edgar,
con apoyo de inteligencia artificial.

| Control | Resultado |
| --- | --- |
| Archivos inspeccionados | 30 |
| Commits inspeccionados | 8 |
| Credenciales reales detectadas en el alcance | 0 |
| Resultado técnico | Satisfactorio dentro del alcance |
| Aceptación del responsable | Autorizada |

### Limitaciones

La revisión no constituye una auditoría
exhaustiva de seguridad.

No comprende todas las ramas, archivos
binarios, imágenes, objetos eliminados,
variables privadas de los proveedores
ni la totalidad del historial de GitHub.

Se mantiene pendiente la comprobación
complementaria de posibles credenciales
expuestas en evidencias de otras ramas.

En caso de confirmarse una exposición,
se deberán rotar las credenciales afectadas
y documentar las medidas adoptadas.

### Decisión

Se acepta el alcance de P09-25 sin declarar
la ausencia absoluta de vulnerabilidades
o credenciales expuestas.

Se conservan los resultados históricos
de la primera ejecución del plan de pruebas.

Evidencia:
[Informe de revisión técnica](evidencias/AVANCE%209/PRUEBAS%20MVP/P09_revision_tecnica_previa.md).

## 13. Consolidación de la primera ronda de QA

**Fecha:** 13 de diciembre de 2026.
**Responsable de integración:** Felipe Hernández.

| Indicador | Resultado |
| --- | ---: |
| Casos abordados | 25 |
| Casos satisfactorios en primera ejecución | 22 |
| Casos con cobertura alternativa aceptada | 2 |
| Revisión de seguridad aceptada con alcance limitado | 1 |
| Pruebas automatizadas aprobadas | 66/66 |
| Fallas funcionales bloqueantes confirmadas | 0 |
| Evidencias gráficas de preparación | 22 |
| Evidencias gráficas definitivas de QA | 23 |

Se consolida la primera ronda de pruebas
con las reservas documentadas en las
secciones 11 y 12.

No se declara el cumplimiento íntegro
de los 25 escenarios originales.

### Actividades pendientes

- Verificar la revocación de sesiones anteriores
  y evaluar el tratamiento del historial Git,
  después de la rotación confirmada de credenciales.

- Confirmar las condiciones de inicio de las
  sesiones con participantes externos.
- Validar P09-21 con un stakeholder real en una futura etapa. Contraste complementario mediante IA documentado en la sección 15.
- Priorizar el hallazgo H01, registrado
  mediante el Issue #39.
- Analizar los resultados de usuarios.
- Ejecutar regresión después de implementar
  las mejoras MUST acordadas.

La primera ronda de pruebas queda documentada
y aceptada dentro de su alcance, sin constituir
una aprobación definitiva del MVP ni una
autorización de publicación en producción.


## 14. Comprobación complementaria de seguridad

**Fecha:** 13 de diciembre de 2026.
**Responsable de integración:** Felipe Hernández.

Se confirmó que una evidencia gráfica publicada
en la rama de validación con usuarios contenía
contraseñas de cuentas de evaluación.

### Medidas correctivas

- Eliminación de la imagen de la rama de trabajo.
- Cambio de las contraseñas expuestas, confirmado
  por el responsable de integración.
- Prohibición de publicar credenciales en las
  futuras evidencias del proyecto.

### Resultado

La rotación de las contraseñas afectadas fue
confirmada por el responsable de integración.

Se mantiene como riesgo residual la permanencia
del archivo en el historial de GitHub.

Queda pendiente verificar la revocación de las
sesiones anteriores y evaluar el tratamiento
seguro del historial.

La aceptación acotada de P09-25 se mantiene,
incorporando esta incidencia como resultado
de la comprobación complementaria.

No se publican las credenciales originales
ni las nuevas.

## 15. Contraste complementario de P09-21

**Fecha:** 13 de diciembre de 2026.
**Método:** Simulación mediante ChatGPT.
**Referencia:** SIM-S01.

Debido a restricciones de tiempo, no fue
posible contrastar el procedimiento de
inclusión del personal de terreno con
un stakeholder real.

La simulación mediante IA identificó las
siguientes propuestas:

- Utilizar canales iniciales de aviso.
- Formalizar la observación mediante un
  canal institucional autorizado.
- Identificar al responsable de recepción.
- Establecer la prioridad de la observación.
- Confirmar su recepción.
- Mantener un identificador de seguimiento.

Resultado hipotético: procedimiento adecuado
con modificaciones.

Se conserva el resultado original de Edgar
como satisfactorio en simulación.

El ejercicio complementario no acredita
la validación organizacional efectiva.

No se generaron tickets reales ni se
realizaron intervenciones operacionales.

Evidencia:
[Simulación SIM-S01](evidencias/AVANCE%209/STAKEHOLDER/simulacion-stakeholder-ia.md).

---

## 16. Verificación de seguridad M02

**Fecha:** 14 de diciembre de 2026.

**Responsable:** Felipe Hernández.

**Prioridad:** MUST de seguridad.

### Autorización

El coordinador autorizó expresamente la
revocación exclusiva de las dos sesiones
anteriores de la cuenta ficticia U01,
confirmando el término de las sesiones
de validación con usuarios.

### Ejecución

Se identificaron y revocaron las dos
sesiones mediante una operación SQL
selectiva en Supabase.

La operación devolvió dos sesiones revocadas.

No se eliminaron usuarios, perfiles,
eventos ni gestiones.

### Verificación posterior

| Indicador | Antes | Después |
| --- | ---: | ---: |
| Usuarios | 10 | 10 |
| Perfiles | 10 | 10 |
| Eventos | 5 | 5 |
| Gestiones | 28 | 28 |
| Sesiones totales | 25 | 23 |
| Tokens de renovación afectados | 2 | 0 |

Las cinco cuentas de evaluación, U01 a U05,
presentan cero sesiones registradas y cero
sesiones con renovación no revocada.

### Resultado y limitaciones

Revocación selectiva satisfactoria.

Se verificó la conservación de las cantidades
de registros y la eliminación de las sesiones
objetivo y sus tokens de renovación asociados.

No se modificaron las políticas RLS,
los permisos ni la estructura de la base.

Los tokens de acceso emitidos previamente
pueden conservar validez hasta su expiración.

El tratamiento del historial Git permanece
como una actividad independiente M03.

---

## 17. Evaluación del riesgo residual M03

**Fecha:** 14 de diciembre de 2026.
**Responsable:** Felipe Hernández.
**Prioridad:** SHOULD.

### Medidas ejecutadas

- Rotación de las contraseñas expuestas,
  confirmada por coordinación.
- Revocación selectiva de sesiones anteriores.
- Verificación de las cinco cuentas de evaluación.
- Integración documental mediante una rama limpia.
- Cierre del PR #42 sin fusionar.

### Verificación del repositorio

Se comprobó que el commit identificado
con credenciales no forma parte del
historial de dev ni de main.

La imagen no se encuentra en los archivos
actuales de dev.

El commit permanece en el historial
de la rama original de validación.

El repositorio es público y registra un fork.

### Riesgo residual

No se acredita la eliminación definitiva
de todas las copias históricas.

La rotación de contraseñas y revocación
de sesiones mitigan el riesgo asociado
a las credenciales anteriormente expuestas.

No se verificó el contenido del fork.

### Tratamiento pendiente

Se propone coordinar una eventual limpieza
del historial con los integrantes del equipo,
considerando las copias externas y las
referencias de Pull Requests.

No se ejecutaron operaciones de reescritura
del historial ni eliminaciones de ramas.

M03 permanece pendiente de tratamiento.

Referencia:
https://docs.github.com/es/authentication/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository
