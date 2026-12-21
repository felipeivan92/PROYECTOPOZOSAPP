# Roadmap de continuidad de Aqua Trace

**Equipo 7 · Base:** `main` al cierre del Avance 9 (PR #45). Las etapas 2 y 3 son propuestas, sin fechas ni recursos aprobados.

## Etapa 1. Capacidades disponibles y mantenimiento inmediato

### Implementado
| Línea | Estado |
|---|---|
| Autenticación y sesiones | Supabase Auth |
| Autorización por rol | Servidor y políticas RLS |
| Eventos priorizados y antecedentes | Cinco eventos ficticios |
| Bloqueo por respaldo insuficiente | Interfaz, API y base de datos; aviso M12 |
| Registro y trazabilidad de gestiones | Folio, evento, estado y auditoría |
| Cierre y anulación | Supervisor |
| Verificación de cierre | 68/68 pruebas automatizadas y 6/6 comprobaciones manuales reportadas |

### Mantenimiento inmediato
- Publicar las guías y mantener el README actualizado.
- Completar las evidencias del Avance 10.
- Confirmar tiempos de sesiones y puntajes SUS, si existen registros válidos.
- Decidir el tratamiento de M03.
- Probar una restauración de respaldo en un entorno aislado.
- Eliminar la evidencia identificable antes del 31 de enero de 2027.

**Salida:** documentación revisada por una persona ajena al desarrollo.

## Etapa 2. Preparación organizacional y responsabilidades
- Entrevistar a un stakeholder real (la simulación con IA no lo reemplaza).
- Definir patrocinador, propietario del proceso, responsable de datos y soporte.
- Ratificar la [matriz RACI](continuidad-organizacional.md).
- Autorizar el tratamiento de datos y validar las reglas operacionales.
- Definir costos, respaldos y procedimiento de contingencia.

**Salida:** acta de acuerdos y autorización explícita para evaluar un piloto.

## Etapa 3. Piloto y evolución posterior

### Piloto propuesto
Grupo pequeño de Analistas y un Supervisor, período acotado, comparación con el procedimiento actual y decisión final de escalar, ajustar o detener.

### Evolución no implementada
- Mejoras priorizadas: filtros adicionales, avisos de terreno, procedencia de antecedentes, autoría de gestiones y contexto de tendencias.
- Importación de CSV/Excel.
- Detección automática de anomalías mediante reglas.
- Integración autorizada con DGA y LI-COR.
- Resúmenes, recurrencia y tendencias por pozo.
- Integración con una plataforma externa de tickets.
- Paginación del historial y administración de usuarios.

## Relación con el roadmap anterior
El roadmap previo planteaba como primer paso incorporar datos de monitoreo y detectar anomalías. El MVP priorizó el flujo de revisión, decisión y trazabilidad con datos ficticios; la carga de datos y la detección automática pasan a la etapa 3.
