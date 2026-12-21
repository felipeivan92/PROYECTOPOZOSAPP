# Continuidad organizacional, adopción y preparación de piloto

**Proyecto:** Aqua Trace\
**Equipo:** 7 · Ingeniería Digital en Acción · USACH\
**Estado:** propuesta para revisión del equipo y eventual organización patrocinadora.

> Este documento separa hechos del MVP, propuestas del equipo y decisiones pendientes. No representa una aprobación de Codelco, Unisource ni de otra organización.

## 1. Propósito

Definir condiciones para que Aqua Trace pueda mantenerse después del desarrollo académico, ser comprendido por nuevos usuarios y, eventualmente, pasar a un piloto controlado.

El MVP actual demuestra un flujo funcional con datos ficticios. No es todavía una plataforma conectada a fuentes operacionales ni una herramienta autorizada para tomar decisiones sobre pozos reales.

## 2. Situación actual

### Capacidades disponibles
- Aplicación web desplegada en Vercel.
- Autenticación mediante Supabase Auth.
- Roles operativos Analista y Supervisor.
- Consulta de eventos ficticios priorizados.
- Visualización de antecedentes DGA/LI-COR ficticios.
- Bloqueo de gestiones con respaldo insuficiente.
- Registro de gestiones con folio.
- Consulta de trazabilidad.
- Cierre y anulación lógica de gestiones.
- Pruebas automatizadas y comprobaciones manuales reportadas en el cierre del Avance 9.

### Condiciones no acreditadas
- Patrocinador organizacional designado.
- Propietario formal del proceso.
- Responsable permanente de soporte técnico.
- Responsable de Supabase y Vercel.
- Presupuesto y continuidad de servicios.
- Autorización para tratar datos reales.
- Integración con sistemas operacionales.
- Entrevista real y aceptación de stakeholder.
- Tiempos individuales y puntajes SUS confirmados.

La simulación de stakeholder mediante IA está documentada como ejercicio complementario. No constituye entrevista ni aceptación organizacional.

## 3. Actores propuestos

| Actor | Interés | Responsabilidad por confirmar |
|---|---|---|
| Patrocinador o jefatura del servicio | Continuidad, recursos y resultados. | Aprobar alcance, presupuesto y piloto. |
| Responsable del proceso de monitoreo | Calidad y pertinencia operacional. | Validar reglas, datos y procedimiento. |
| Analista | Revisión y registro de eventos. | Operar el flujo y reportar incidencias. |
| Supervisor | Control de gestiones. | Supervisar cierres, anulaciones y calidad. |
| Responsable de datos | Uso autorizado de antecedentes. | Definir clasificación, acceso, retención y autorización. |
| Soporte TI / plataforma | Disponibilidad y seguridad. | Administrar Vercel, Supabase, accesos, respaldos y recuperación. |
| Equipo desarrollador | Transferencia de conocimiento. | Entregar documentación y resolver observaciones. |

Los cargos describen funciones necesarias, no personas que hayan aceptado asumirlas.
### Clasificación de actores según poder e interés

| Actor | Poder | Interés | Estrategia de involucramiento |
|---|---|---|---|
| Patrocinador o jefatura | Alto | Alto | Gestionar de cerca y acordar recursos. |
| Responsable del proceso | Alto | Alto | Involucrar en decisiones y validaciones. |
| Analista | Bajo | Alto | Mantener informado y recoger retroalimentación. |
| Supervisor | Alto | Alto | Involucrar en la validación del flujo. |
| Responsable de datos | Alto | Alto | Acordar permisos y condiciones de uso. |
| Soporte TI | Alto | Alto | Coordinar mantenimiento, seguridad y disponibilidad. |
| Equipo desarrollador | Bajo | Alto | Facilitar la transferencia de conocimiento. |

La clasificación corresponde a una estimación del equipo para una eventual implementación organizacional. Debe validarse con los actores reales antes de iniciar un piloto.


## 4. Matriz RACI propuesta

R = ejecuta; A = responsable final (una sola por actividad); C = consultado; I = informado.

| Actividad | Patrocinador | Propietario del proceso | Analista | Supervisor | TI / plataforma | Responsable de datos |
|---|---|---|---|---|---|---|
| Revisar eventos | I | A | R | I | I | C |
| Registrar gestión | I | A | R | I | I | C |
| Cerrar o anular gestión | I | A | I | R | I | C |
| Definir reglas operacionales | I | A/R | C | C | I | C |
| Alta y baja de usuarios | I | A | I | C | R | C |
| Respaldos y recuperación | I | C | I | I | A/R | C |
| Gestión de incidentes | I | A | C | C | R | C |
| Autorizar datos reales | C | C | I | C | C | A/R |
| Aprobar piloto | A | R | C | C | C | C |

Esta matriz es una propuesta y debe validarse con la organización, incluyendo suplentes.

### Responsables propuestos para la etapa académica
Propuesta basada en la distribución de los Avances 8 y 9, **pendiente de ratificación del equipo**. No asigna funciones a ninguna organización externa.

| Función | Responsable propuesto |
|---|---|
| Mantenimiento funcional del MVP | Omar Carvajal |
| Seguridad, accesos, Supabase, Vercel y publicación | Felipe Hernández |
| Pruebas y regresión | Edgar Romero |
| Validación con usuarios y priorización | Pablo Urrutia |

## 5. Plan de adopción

### Etapa 1 — Presentación
- Demostrar el flujo con eventos ficticios.
- Explicar qué hace y qué no hace el MVP.
- Entregar guía de uso y canal de soporte.
- Recoger dudas y observaciones.

### Etapa 2 — Validación de proceso
- Entrevistar a un stakeholder real.
- Confirmar reglas de revisión y respaldo.
- Validar vocabulario, prioridades y datos requeridos.
- Identificar cómo se integra la plataforma al procedimiento vigente.
- Definir qué sistema conserva el registro oficial.

### Etapa 3 — Preparación de usuarios
- Crear cuentas individuales.
- Asignar roles de mínimo privilegio.
- Capacitar Analistas y Supervisores.
- Realizar ejercicios con datos ficticios.
- Verificar que cada usuario complete tareas sin ayuda.

### Etapa 4 — Seguimiento
- Registrar uso y errores.
- Revisar incidencias y solicitudes periódicamente.
- Medir tiempos y trazabilidad.
- Realizar reuniones de revisión.
- Acordar criterios de continuidad, ajuste o detención.

### Análisis de adopción
| Factor | Evidencia disponible | Implicancia |
|---|---|---|
| A favor: flujo principal corto | 5/5 usuarios reportados registraron y consultaron una gestión. | Conservar el recorrido en el piloto. |
| Barrera: no se entiende el bloqueo | 5/5 reportados con dudas; se agregó un aviso (M12). | Volver a probar el aviso con usuarios. |
| Barrera: autoría poco visible | 4/5 reportados (M13, pendiente). | Priorizar antes del piloto. |
| Barrera: datos no conectados | El MVP no importa archivos ni se conecta a DGA o LI-COR. | Riesgo de doble digitación; definir el registro oficial. |
| Barrera: sin patrocinador | No hay entrevista real con stakeholder. | No es posible afirmar disposición a adoptar. |

## 6. Indicadores de adopción

| Indicador | Definición | Fuente |
|---|---|---|
| Usuarios activos | Usuarios autorizados que ingresan durante el período. | Registros de autenticación disponibles. |
| Cobertura de revisión | Eventos revisados / eventos asignados. | Registro de operación acordado. |
| Trazabilidad completa | Gestiones con folio y vínculo correcto / total de gestiones. | Base de datos y revisión. |
| Bloqueo correcto | Intentos sin respaldo rechazados. | Pruebas y logs controlados. |
| Tiempo de gestión | Tiempo desde revisar evento hasta registrar decisión. | Observación durante piloto. |
| Incidencias | Número y severidad de problemas. | Registro de soporte. |
| Satisfacción | Resultado del instrumento acordado, por ejemplo SUS. | Encuesta aplicada y consolidada. |

No publicar métricas como resultados reales hasta ejecutar el piloto y recopilar datos verificables.

## 7. Condiciones de entrada al piloto

| Condición | Evidencia requerida | Estado |
|---|---|---|
| MVP disponible | URL y verificación de despliegue. | Disponible según cierre Avance 9. |
| Pruebas técnicas | Resultados automatizados y manuales. | Reportados en README de cierre. |
| Manual de uso | Guía revisada por usuario no desarrollador. | Revisión realizada el 20/12/2026, según evidencia [A10-10](evidencias/AVANCE%2010/README.md). Se incorporó un glosario a partir de las observaciones reportadas. |
| Responsable operacional | Designación formal. | Pendiente. |
| Responsable TI | Designación y canal de soporte. | Pendiente. |
| Autorización de datos | Aprobación formal y clasificación. | Pendiente. |
| Reglas operacionales | Validación por especialista. | Pendiente para uso real. |
| Respaldo y recuperación | Procedimiento probado. | Pendiente de confirmación. |
| Capacitación | Registro de usuarios capacitados. | Pendiente. |
| Aprobación de piloto | Acta con alcance, fechas y responsables. | Pendiente. |

No iniciar un piloto con datos reales mientras autorización, seguridad, responsables y respaldo no estén aprobados.

## 8. Diseño propuesto del piloto

**Objetivo:** comprobar si Aqua Trace facilita la revisión de eventos y la trazabilidad de gestiones en un entorno controlado, sin sustituir de inmediato el procedimiento oficial.

**Alcance sugerido:** grupo pequeño de Analistas y un Supervisor, conjunto acotado de eventos, período definido antes del inicio, datos ficticios o reales expresamente autorizados y procedimiento manual vigente disponible como respaldo.

**Indicadores:** porcentaje de eventos revisados, gestiones vinculadas a folio/evento, bloqueos correctos por respaldo insuficiente, tiempo mediano, incidencias y satisfacción.

**Metas iniciales para acordar antes del piloto:**
- 100 % de gestiones registradas con folio y evento asociado.
- 0 gestiones aceptadas cuando el respaldo es insuficiente.
- 100 % de cambios de estado con autor y fecha de auditoría.
- Medir tasa de tareas completadas y tiempo mediano; fijar umbrales después de levantar línea base.
- 0 incidentes críticos de seguridad.

**Comparación:** medir proceso actual y uso de Aqua Trace con tareas equivalentes. Comparar tiempo, errores, trazabilidad y percepción. No atribuir mejoras causales si no existe una línea base comparable.

**Criterios de decisión (umbrales a ratificar antes del piloto):**

| Decisión | Criterio |
|---|---|
| Escalar | Se cumplen las metas, sin incidentes críticos, con responsables, presupuesto y autorización de datos para la etapa siguiente. |
| Ajustar y repetir | Trazabilidad y seguridad se cumplen, pero hay tareas que requieren ayuda, problemas de usabilidad o tiempos sin mejora. |
| Detener | Acceso indebido o exposición de datos, gestiones perdidas o aceptadas sin respaldo sin corrección, o falta de responsable o autorización. |

## 9. Continuidad técnica

Antes de una operación sostenida, acordar:
- Titularidad y administración de GitHub, Vercel y Supabase.
- Cuentas institucionales y MFA cuando esté disponible.
- Administración de perfiles y baja de usuarios.
- Plan, costo y responsable de servicios.
- Frecuencia, retención y prueba de restauración de respaldos.
- Monitoreo de errores y disponibilidad.
- Proceso de actualización y aprobación mediante PR.
- Gestión de vulnerabilidades y rotación de secretos.
- Inventario de dependencias y documentación de recuperación.

La existencia de proyectos Vercel/Supabase no implica acuerdo de soporte, presupuesto ni SLA.

### Soporte y financiamiento
| Necesidad | Situación actual | Por definir |
|---|---|---|
| Hosting (Vercel) | Proyecto académico publicado. | Plan, titular de la cuenta y costo según las condiciones vigentes para uso organizacional. |
| Base de datos y autenticación (Supabase) | Proyecto de evaluación; se pausó una vez durante el Avance 9. | Plan que asegure disponibilidad y respaldos. |
| Soporte a usuarios | Sin canal formal. | Responsable, horario y canal. |
| Mantenimiento | Equipo académico. | Horas y responsable después de la asignatura. |

### Estimación de costos de continuidad

Se propone un escenario referencial para mantener Aqua Trace durante un eventual piloto de alcance reducido.

| Concepto | Base de cálculo | Costo mensual CLP |
|---|---|---:|
| Hosting Vercel | Supuesto de USD 20 mensuales | $19.000 |
| Supabase | Supuesto de USD 25 mensuales | $23.750 |
| Dominio propio opcional | Provisión equivalente a USD 2 mensuales | $1.900 |
| Mantenimiento y soporte técnico | 5 horas mensuales a $25.000 por hora | $125.000 |
| Reserva para contingencias | Provisión mensual | $20.000 |
| **Total mensual estimado** | | **$189.650** |
| **Total anual estimado** | 12 meses | **$2.275.800** |

Supuestos y consideraciones:

- Tipo de cambio referencial: $950 CLP por USD.
- Los valores son supuestos presupuestarios, no cotizaciones comerciales verificadas.
- Las horas de mantenimiento consideran revisión de servicios, accesos, respaldos, dependencias e incidencias menores.
- El dominio propio es opcional.
- No se incluyen impuestos, integraciones externas, desarrollo de nuevas funcionalidades ni consumos adicionales.
- El costo definitivo depende del volumen de uso, los planes contratados y las condiciones del piloto.
- La organización patrocinadora deberá aprobar el presupuesto y designar al responsable de su administración.

Esta estimación no representa un gasto actual del equipo ni un compromiso financiero de Codelco o Unisource.

### Seguridad y privacidad
- Solo datos ficticios hasta contar con autorización formal.
- Cuentas individuales con el mínimo rol necesario; baja oportuna de perfiles.
- Durante el Avance 9 se documentó una exposición de credenciales: se rotaron contraseñas y se revocaron sesiones (M02). El tratamiento del historial Git (M03) sigue pendiente.
- Grabaciones y consentimientos de las sesiones quedan fuera de GitHub, con acceso restringido, y deben eliminarse a más tardar el 31 de enero de 2027.
- No se ha realizado una auditoría exhaustiva de seguridad.

### Plan de contingencia
| Situación | Respuesta propuesta |
|---|---|
| Aplicación o Supabase no disponible | Volver al procedimiento manual vigente; anotar evento, decisión, hora y responsable para regularizar después. |
| Guardado no confirmado | Reintentar desde el mismo formulario (reutiliza el folio) y revisar el listado. |
| Cuenta comprometida | Desactivar el perfil, revocar sesiones y rotar la contraseña. |
| Publicación defectuosa | Con autorización, volver al despliegue anterior en Vercel y corregir mediante Pull Request. |
| Pérdida de datos | Restaurar en entorno aislado, verificar y recién entonces decidir el reemplazo. |

### Paquete de traspaso

| Componente | Estado actual | Acción pendiente |
|---|---|---|
| Titularidad de cuentas | Servicios habilitados para el proyecto académico. | Definir titularidad institucional y responsables permanentes. |
| Repositorio | Código, documentación, pruebas y evidencias centralizados en GitHub. | Revisar permisos y formalizar un eventual traspaso. |
| Credenciales | Procedimientos de seguridad y rotación documentados. | Verificar vigencia de accesos y revocar los que ya no correspondan. |
| Decisiones de arquitectura | Arquitectura, limitaciones y deuda técnica documentadas. | Mantener actualizados los antecedentes ante futuras modificaciones. |

El paquete documental permite preparar la transferencia del proyecto a otro equipo. No implica que la titularidad de los servicios o las responsabilidades organizacionales hayan sido transferidas formalmente.

La entrega de accesos deberá realizarse mediante canales seguros y autorizados, sin publicar credenciales en el repositorio.

## 10. Riesgos

| Riesgo | Tratamiento propuesto |
|---|---|
| Falta de dueño del producto | Designar patrocinador y propietario del proceso. |
| Datos reales sin autorización | No cargarlos; exigir aprobación y controles. |
| Pérdida de conocimiento | Mantener guías, RACI y transferencia técnica. |
| Caída de servicio externo | Definir contingencia y procedimiento manual. |
| Restauración no probada | Programar y documentar simulacro. |
| Uso fuera del alcance | Comunicar limitaciones y capacitar. |
| M03 residual de seguridad/historial | Mantener el riesgo documentado y aprobar su tratamiento. |

## 11. Acuerdos pendientes
1. Patrocinador.
2. Propietario del proceso.
3. Responsable TI y suplente.
4. Responsable de datos.
5. Fuente oficial y autorización de uso.
6. Presupuesto de infraestructura y soporte.
7. Política de respaldos y retención.
8. Alcance, duración e indicadores del piloto.
9. Criterios de aceptación y decisión final.

## 12. Conclusión
Aqua Trace dispone de un MVP integrado que demuestra el flujo principal con datos ficticios. Para convertirlo en una solución sostenible se requiere asignar responsabilidades, validar reglas con un stakeholder real, autorizar el tratamiento de datos, probar respaldos y acordar recursos.

La recomendación es completar la transferencia documental y organizacional y luego evaluar un piloto acotado. La adopción no debe darse por aprobada hasta que la organización confirme formalmente estas condiciones.
