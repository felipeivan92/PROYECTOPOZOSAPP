
# Plan de pruebas del MVP · Aqua Trace

**Proyecto:** Aqua Trace  
**Equipo:** 7  
**Avance:** 9  
**Fecha de preparación:** 12 de diciembre de 2026  
**Estado:** Plan preparado, pendiente de ejecución.

## 1. Objetivo

Verificar que el MVP de Aqua Trace permita completar
el flujo principal definido en las historias de usuario
del Avance 4, antes de iniciar las sesiones de validación
con usuarios y stakeholders.

El plan considera el trabajo desarrollado durante
la prueba de concepto del Avance 7 y el robustecimiento
funcional y de seguridad del Avance 8.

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
| Dirección | https://proyecto-pozos-app.vercel.app |
| Rama de trabajo | avance9/validacion-mvp |
| Rama de integración | dev |
| Rama de producción | main |
| Commit de referencia del Avance 8 | cb4e7e0 |
| Commit del MVP evaluado | Pendiente |
| Base de datos | Supabase |
| Fecha de ejecución | Pendiente |

## 4. Criterios de aceptación

| Código | Historia | Criterio |
| --- | --- | --- |
| CA-01 | HU-02 | Visualizar las anomalías priorizadas e identificar cuál requiere atención primero. |
| CA-02 | HU-01 | Consultar los antecedentes, valores, criterios de detección y comparación de evidencia DGA y LI-COR. |
| CA-03 | HU-01 | Reconocer eventos sin respaldo suficiente y mantenerlos pendientes sin permitir su gestión. |
| CA-04 | HU-03 | Registrar una acción, resultado y comentario válidos, asociados al evento y al usuario autorizado. |
| CA-05 | HU-04 | Consultar la gestión, su respaldo asociado y su estado actualizado. |

Estos criterios operacionalizan las historias
de usuario del flujo principal y deberán ser
revisados por el equipo.

## 5. Plan de pruebas

Cada criterio contempla tres casos:

- Flujo completo.
- Camino alternativo o de error.
- Caso límite.

### CA-01 · Visualización de anomalías priorizadas

| Elemento evaluado | Situación inicial y acción | Resultado esperado observable | Estado |
| --- | --- | --- | --- |
| P09-01 · Flujo completo | Iniciar sesión como Analista y consultar eventos con distintas prioridades. | Se identifican los eventos y su prioridad, permitiendo reconocer cuál requiere atención primero. | Pendiente |
| P09-02 · Camino alternativo | Consultar eventos cuando no existen anomalías de prioridad alta. | Se visualizan los eventos disponibles sin atribuirles una prioridad incorrecta. | Pendiente |
| P09-03 · Caso límite | Consultar un conjunto de prueba que contiene un único evento. | El evento conserva su prioridad y puede seleccionarse correctamente. | Pendiente |

### CA-02 · Revisión de antecedentes

| Elemento evaluado | Situación inicial y acción | Resultado esperado observable | Estado |
| --- | --- | --- | --- |
| P09-04 · Flujo completo | Seleccionar un evento ficticio con respaldo suficiente. | Se muestran código de obra, fecha, valor medido, límite o criterio, tipo de anomalía y comparación de evidencia DGA y LI-COR. | Pendiente |
| P09-05 · Camino de error | Seleccionar un evento con información incompleta. | Se identifica qué antecedente falta, sin mostrar datos inexistentes como válidos. | Pendiente |
| P09-06 · Caso límite | Consultar un evento ficticio cuyo valor coincide con el límite establecido. | Se muestran el valor y el límite sin alterar el criterio de evaluación definido. | Pendiente |

### CA-03 · Evento sin respaldo suficiente

| Elemento evaluado | Situación inicial y acción | Resultado esperado observable | Estado |
| --- | --- | --- | --- |
| P09-07 · Flujo completo | Seleccionar el evento 7002, sin respaldo suficiente. | El evento permanece pendiente y la aplicación informa que se requieren antecedentes adicionales. | Pendiente |
| P09-08 · Camino de error | Intentar registrar una gestión para el evento 7002 mediante una solicitud autenticada a la API. | El servidor rechaza la operación y no almacena una gestión inválida. | Pendiente |
| P09-09 · Caso límite | Seleccionar un evento ficticio que dispone de respaldo parcial, pero carece de un antecedente indispensable. | Se mantiene bloqueado el registro de la gestión mientras el respaldo sea insuficiente. | Pendiente |

### CA-04 · Registro de una gestión

| Elemento evaluado | Situación inicial y acción | Resultado esperado observable | Estado |
| --- | --- | --- | --- |
| P09-10 · Flujo completo | Seleccionar el evento 7001 como Analista y registrar una acción, resultado y comentario válidos. | La aplicación confirma el registro, genera un folio y almacena la gestión con estado Registrada. | Pendiente |
| P09-11 · Camino de error | Intentar registrar una gestión con comentario vacío. | La operación es rechazada y no se crea un registro inválido. | Pendiente |
| P09-12 · Caso límite | Registrar una gestión con un comentario válido de exactamente 300 caracteres. | La gestión es aceptada sin truncar el comentario. | Pendiente |

### CA-05 · Consulta y trazabilidad

| Elemento evaluado | Situación inicial y acción | Resultado esperado observable | Estado |
| --- | --- | --- | --- |
| P09-13 · Flujo completo | Consultar una gestión registrada y efectuar su cierre mediante el rol Supervisor. | Se conserva el folio, evento, decisión y respaldo asociado, mostrando el estado actualizado. | Pendiente |
| P09-14 · Camino de error | Intentar consultar una gestión ajena mediante una cuenta Analista sin autorización. | Se rechaza el acceso al registro sin revelar su contenido. | Pendiente |
| P09-15 · Caso límite | Intentar modificar una gestión previamente anulada. | La operación es rechazada y el registro conserva su información y estado Anulada. | Pendiente |

## 6. Definición de terminado

Antes de realizar las sesiones con usuarios
se deberán comprobar las siguientes condiciones:

- [ ] Historias del flujo principal operativas.
- [ ] Criterios de aceptación satisfechos.
- [ ] Plan de pruebas ejecutado.
- [ ] Estados de carga gestionados.
- [ ] Estados de error gestionados.
- [ ] Permisos verificados.
- [ ] Despliegue operativo.
- [ ] Ausencia de fallas que bloqueen el flujo principal.
- [ ] Cuentas nuevas preparadas para los participantes.
- [ ] Datos ficticios disponibles.
- [ ] Versión de evaluación identificada.

## 7. Registro de fallas

Cada falla detectada durante la ejecución
del plan será registrada mediante un Issue
en GitHub, utilizando la ficha de hallazgo
establecida en el curso.

| Issue | Caso asociado | Falla observada | Estado |
| --- | --- | --- | --- |
| Pendiente | Pendiente | Sin ejecución registrada | Pendiente |

Las fallas se clasificarán como:

- Corrección inmediata.
- Pendiente.
- Limitación conocida.

La clasificación será revisada por el equipo
antes de decidir las acciones correspondientes.

## 8. Resultados de ejecución

| Indicador | Resultado |
| --- | ---: |
| Historias de usuario consideradas | 4 |
| Criterios de aceptación propuestos | 5 |
| Casos de prueba planificados | 15 |
| Casos ejecutados | 0 |
| Casos satisfactorios | 0 |
| Casos fallidos | 0 |
| Casos pendientes | 15 |

Los resultados se actualizarán después de ejecutar
las pruebas sobre la versión desplegada.

## 9. Documentación relacionada

- [Historias de usuario del Avance 4](historias.md)
- [Diseño de prueba de usuarios](prueba-usuarios.md)
- [Pauta de validación](pauta-validacion.md)
- [Arquitectura de la prueba de concepto](arquitectura.md)
- [Robustecimiento funcional](robustecimiento.md)
- [Seguridad y permisos](permisos.md)
- [Validación de producción del Avance 8](validacion_produccion.md)

## 10. Consideraciones

Las pruebas técnicas del Avance 8 se conservan
como antecedentes del desarrollo.

El presente plan deberá ejecutarse antes
de las sesiones con usuarios del Avance 9.

No se modificarán las funcionalidades entre
una sesión de usuario y otra.

Las grabaciones, consentimientos e información
identificable de los participantes no serán
incorporados al repositorio.
