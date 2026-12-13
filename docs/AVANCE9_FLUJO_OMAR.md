# Avance 9 · Flujo principal del MVP · Preparación para PR

**Responsable técnico:** Omar (Equipo 7). **Integración prevista:** `avance9/flujo-principal` → `avance9/validacion-mvp`.

## Cambio propuesto

- HU-02: carga real de eventos desde Supabase por una API protegida, prioridades Alta/Media/Baja y filtros. Ningún evento de menor prioridad queda excluido.
- HU-01: revisión de código de obra, fecha, tipo de anomalía, mediciones, límite, DGA y LI-COR. Los antecedentes faltantes se indican explícitamente.
- HU-01 alternativo: los eventos sin respaldo suficiente mantienen el bloqueo existente en la interfaz, en la API `/api/gestion` y en RLS.
- HU-03: el registro de gestiones y sus validaciones se reutilizan sin alteraciones.
- HU-04: trazabilidad visible entre la gestión, el folio, el estado y el evento seleccionado. Se muestra únicamente la información autorizada al rol, dentro del alcance de la lista de gestiones de la API (máximo 100).
- Ampliación de datos ficticios mediante una migración aditiva de Supabase, sin destruir ni recrear las tablas ni las políticas RLS del Avance 8.

## Precondiciones

1. Revisar los cambios sobre `avance9/validacion-mvp`.
2. Verificar que todo evento marcado con respaldo tenga antecedentes completos. Si hay inconsistencias la migración se revierte.
3. Ejecutar `npm test` con Node.js 24 en la raíz del repositorio.
4. Revisar `db/003_eventos_mvp.sql` con Felipe, hacer respaldo de la base y ejecutarlo una única vez en el entorno Supabase de evaluación. Reejecutar solo después de revisar.
5. Configurar y verificar Vercel Preview con sus variables de entorno Supabase. No exponer tokens ni contraseñas.
6. Ejecutar pruebas reales en Preview con una cuenta de Analista y una de Supervisor, y registrar commit, URL y evidencia antes de las sesiones de usuarios.

## Casos prioritarios de verificación

| Caso | Resultado esperado |
| --- | --- |
| P09-01, 02, 03 | Lista de prioridades ordenada y con todos los eventos; filtrado correcto, con un solo evento y sin Alta. |
| P09-04 | Evento 7001 muestra fecha, código de obra, valores y comparación DGA/LI-COR. |
| P09-05, 09 | Evento 7005 muestra falta de lectura DGA y mantiene gestión bloqueada. |
| P09-06 | Evento 7003 conserva exactamente 0,600 L/s frente a un límite de 0,600 L/s. |
| P09-07, 08 | Evento 7002 queda Pendiente; petición API para registrarlo se rechaza. |
| P09-10, 11, 12 | Evento 7001 se registra con folio; comentario vacío se rechaza; 300 caracteres válidos son aceptados. |
| P09-13, 14, 15 | Supervisor cierra la gestión; el Analista no accede a gestiones ajenas; una gestión anulada no se reabre. |
| P09-16 | Prueba de humo desde un móvil con cuenta ficticia exclusiva, desde el inicio de sesión hasta el cierre. |

**Advertencia de alcance:** pruebas unitarias locales no acreditan que Supabase, Vercel Preview o las políticas RLS de producción hayan sido verificados. No marcar como completados los casos P09 hasta hacerlos con evidencias del entorno desplegado.

## Bitácora de IA · desarrollo

- **Objetivo:** completar HU-01 a HU-04 sin reemplazar autenticación, API de gestión ni la seguridad implementada en el Avance 8.
- **Instrucción de trabajo:** revisar `docs/historias.md`, el estado del MVP y las pruebas, crear el flujo de prioridades, antecedentes, registro y trazabilidad, preparar datos ficticios y nuevas pruebas, trabajando en rama `avance9/flujo-principal`.
- **Propuesta generada con apoyo de IA:** módulos `src/eventos-rest.mjs`, `api/eventos.mjs`, `src/public/eventos-ui.js`, migración `db/003_eventos_mvp.sql` y tests; integración no destructiva al panel existente.
- **Decisión humana pendiente:** revisión técnica del SQL y de sus datos ficticios; ejecución sobre Supabase; aprobación del PR de integración.
- Se revisaron las cuatro historias en `docs/historias.md`. Se incorporó una restricción de integridad para impedir respaldos incompletos y se corrigió la carga en distinto orden de eventos y gestiones.
- La verificación local usa respuestas simuladas. Quedan pendientes la migración en evaluación y la comprobación con ambos perfiles.

## Validación con Edgar

Para cada hallazgo registrar ID, caso P09, resultado observado y esperado, evidencia anonimizada, clasificación MoSCoW y acuerdo del equipo. Solo para MUST acordados crear cambios en `avance9/mejoras-must` con el ID en commit y PR hacia `avance9/validacion-mvp`. Solicitar a Edgar la repetición del caso y registrar versión, resultado y evidencia antes de cerrarlo.
