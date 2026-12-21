# Arquitectura actual de Aqua Trace

**Equipo:** 7 · Ingeniería Digital en Acción · USACH\
**Versión:** MVP integrado del Avance 9\
**Producción:** https://proyecto-pozos-app.vercel.app\
**Revisión documental:** 20 de diciembre de 2026

> Este documento describe la arquitectura integrada basada en Vercel y Supabase. La PoC del Avance 7, basada en Turso/SQLite, se conserva en [`arquitectura-poc-avance7.md`](arquitectura-poc-avance7.md).

## 1. Vista general

Aqua Trace permite consultar eventos ficticios de monitoreo, revisar antecedentes y registrar o supervisar gestiones. La decisión operacional permanece en manos del usuario.

```mermaid
flowchart TD
    U[Analista o Supervisor] --> B[Navegador]
    B -->|HTTPS| V[Vercel]
    V --> UI[Interfaz HTML CSS JavaScript]
    B -->|"/api/auth y /api/panel"| API[Funciones API Node.js]
    B -->|"/api/eventos y /api/gestion"| API
    API --> AUTH[Supabase Auth]
    API -->|JWT del usuario y clave publicable| DB[(Supabase PostgreSQL)]
    DB --> RLS[Políticas RLS y restricciones]
    RLS --> API
    API --> B
```

## 2. Componentes

| Componente | Responsabilidad | Archivos |
|---|---|---|
| Interfaz pública | Inicio de sesión y recursos estáticos. | `src/public/login.html`, `login.js`, `estilo.css` |
| Panel privado | Eventos, detalle, formulario e historial. | `src/private/panel.html`, `src/public/app.js`, `eventos-ui.js` |
| Autenticación | Iniciar, verificar y cerrar sesiones. | `api/auth.mjs`, `src/auth.mjs` |
| Sesión | Cookie y validación de origen. | `src/sesion.mjs` |
| Autorización | Identidad, perfil activo y rol. | `src/autorizacion.mjs` |
| API eventos | Consulta y orden por prioridad. | `api/eventos.mjs`, `src/eventos-rest.mjs` |
| API gestiones | Registro, consulta, resumen, cierre y anulación. | `api/gestion.mjs`, `src/gestion-rest.mjs`, `src/gestion.mjs` |
| Persistencia | Perfiles, eventos y gestiones. | Supabase PostgreSQL; SQL `db/001`, `002`, `003` |
| Publicación | Archivos y funciones serverless. | `vercel.json` |
| Pruebas | Pruebas Node.js. | `src/*.test.mjs`, `npm test` |

## 3. Autenticación y acceso
1. El usuario envía credenciales a `POST /api/auth`.
2. El backend autentica mediante Supabase Auth.
3. El servidor establece la cookie `__Host-aqua_session`.
4. La cookie usa `Path=/`, `HttpOnly`, `Secure` y `SameSite=Lax`; la duración se limita a 3.600 segundos.
5. `api/panel.mjs` y las API protegidas utilizan `src/autorizacion.mjs`.
6. Se verifica token, identidad, perfil único, activo y rol operativo.
7. Si la autorización falla, el servidor no entrega el panel ni los datos protegidos.

## 4. Endpoints principales

| Método | Ruta | Función |
|---|---|---|
| GET | `/api/auth` | Verificar sesión actual. |
| POST | `/api/auth` | Iniciar o cerrar sesión según la acción. |
| GET | `/api/panel` | Entregar panel privado si hay autorización. |
| GET | `/api/eventos` | Consultar eventos; admite `id_evento`. |
| GET | `/api/gestion` | Consultar gestiones o resumen. |
| POST | `/api/gestion` | Registrar gestión. |
| PATCH | `/api/gestion` | Cambiar estado de gestión. |

`vercel.json` reescribe `/`, `/panel` e `/index.html` hacia `/api/panel`.

## 5. Modelo de datos

| Entidad | Propósito |
|---|---|
| `perfil` | Relaciona usuario Supabase Auth con nombre, rol y estado activo. |
| `evento` | Conserva antecedentes del evento de monitoreo. |
| `gestion` | Registra decisión, comentario, estado y auditoría. |

La gestión mantiene `folio`, `id_evento`, `id_usuario`, `fecha_hora`, `estado`, `fecha_actualizacion`, `actualizado_por` y `motivo_anulacion`. No se concede eliminación física desde la aplicación.

## 6. Roles

| Operación | Analista | Supervisor | Administrador |
|---|---:|---:|---:|
| Consultar eventos | Sí | Sí | No |
| Registrar gestión respaldada | Sí | No | No |
| Consultar gestiones propias | Sí | Sí | No |
| Consultar todas las gestiones | No | Sí | No |
| Cerrar gestión | No | Sí | No |
| Anular con motivo | No | Sí | No |

La autorización se aplica en servidor y se refuerza en PostgreSQL mediante RLS, permisos mínimos, restricciones y trigger de transiciones.

## 7. Estados y trazabilidad

Transiciones permitidas:
- `Registrada → Cerrada`
- `Registrada → Anulada`
- `Cerrada → Anulada`

La anulación exige motivo no vacío de hasta 300 caracteres, conserva el registro y no permite reapertura desde la aplicación.

## 8. Datos ficticios
La migración `db/003_eventos_mvp.sql` agrega antecedentes y prioridades a los eventos 7001–7005. Son escenarios demostrativos, no mediciones reales ni validación de umbrales operacionales.

| Evento | Prioridad | Respaldo |
|---|---|---|
| 7001 | Alta | Suficiente |
| 7002 | Alta | Insuficiente |
| 7003 | Media | Suficiente |
| 7004 | Baja | Suficiente |
| 7005 | Media | Insuficiente |

## 9. Seguridad
- Supabase Auth verifica identidad.
- La cookie protege el token de sesión.
- El backend verifica perfil y rol.
- Las API validan cada operación.
- PostgreSQL aplica RLS, restricciones y auditoría.
- No se concede `DELETE` sobre tablas operativas.
- No se deben publicar claves, tokens ni contraseñas.

## 10. Publicación
Vercel utiliza `src/public` como directorio de salida y ejecuta las funciones de `api/`. Dominio documentado: https://proyecto-pozos-app.vercel.app. La rama de producción indicada en el README es `main`.

## 11. Límites del MVP
No hay importación CSV/Excel, conexión directa a DGA o LI-COR, detección automática sobre telemetría real, emisión de tickets externos, paginación del historial ni administración operativa de usuarios Administrador.

La PoC del Avance 7 utilizaba Turso/SQLite y `src/local.mjs`; esa ruta es histórica y no reproduce el flujo integrado actual.
