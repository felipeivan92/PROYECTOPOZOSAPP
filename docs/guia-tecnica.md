# Guía técnica y de mantenimiento de Aqua Trace

**Repositorio:** https://github.com/felipeivan92/PROYECTOPOZOSAPP\
**Producción:** https://proyecto-pozos-app.vercel.app\
**Runtime declarado:** Node.js 24.x

## 1. Propósito
Permitir que una persona técnica comprenda la aplicación, prepare un entorno de evaluación, ejecute pruebas y mantenga el proyecto sin exponer secretos ni afectar producción.

## 2. Tecnologías
- Interfaz: HTML, CSS y JavaScript.
- Backend: Node.js 24.x mediante funciones de Vercel.
- Autenticación: Supabase Auth.
- Persistencia: PostgreSQL de Supabase.
- Seguridad: RLS, permisos mínimos por columna, restricciones y trigger de auditoría.
- Publicación: Vercel.
- Control de versiones: GitHub.
- Pruebas: Node.js `node:test`.

## 3. Requisitos
Git, Node.js 24.x, acceso al repositorio, proyecto Supabase separado para evaluación, proyecto Vercel autorizado y cuentas de prueba con perfiles asociados. No se requieren credenciales productivas para leer código o ejecutar pruebas automatizadas.

## 4. Obtener el código
```bash
git clone https://github.com/felipeivan92/PROYECTOPOZOSAPP.git
cd PROYECTOPOZOSAPP
git switch main
```
Crear una rama propia desde la base acordada. No trabajar directamente en `main`.

## 5. Variables de entorno
| Variable | Uso |
|---|---|
| `SUPABASE_URL` | URL HTTPS del proyecto Supabase. |
| `SUPABASE_PUBLISHABLE_KEY` | Clave publicable utilizada por el backend para comunicarse con Supabase. |

`.env.example` conserva `TURSO_DATABASE_URL` y `TURSO_AUTH_TOKEN` por compatibilidad histórica con la PoC del Avance 7. No son las variables utilizadas por el flujo integrado actual de Supabase.

- Configurar variables en los entornos Vercel autorizados.
- No subir `.env`, tokens, contraseñas ni claves privadas.
- No usar una clave `service_role` en el navegador.
- No copiar variables de producción a entornos personales.
- Rotar cualquier secreto publicado accidentalmente.

## 6. Migraciones SQL
Archivos versionados:
1. `db/001_esquema_inicial.sql`
2. `db/002_seguridad_y_validaciones.sql`
3. `db/003_eventos_mvp.sql`

En un proyecto Supabase nuevo y aislado, revisar y ejecutar 001, luego 002 y finalmente 003. Crear después cuentas ficticias en Supabase Auth y asociar perfiles activos con los roles de prueba.

**Base existente:** no ejecutar 001 ni 002 sobre una base ya configurada. 001 crea tablas y datos iniciales; 002 configura permisos y políticas y comprueba condiciones previas. 003 es un incremento aditivo, pero debe revisarse, respaldarse y contrastarse con el estado real antes de aplicarse. No asumir que debe ejecutarse de nuevo.

Toda intervención en una base compartida requiere autorización, respaldo verificable y plan de reversa. Esta guía no autoriza cambios en producción.

### Cuentas y roles (solo entorno de evaluación)
1. En Supabase Authentication, crear una cuenta ficticia por persona.
2. Copiar su identificador y asociar un perfil desde el editor SQL:

```sql
INSERT INTO public.perfil (id_usuario, nombre, rol, activo)
VALUES ('<UUID_DE_LA_CUENTA>', 'Analista de prueba', 'Analista', TRUE);
```

Roles válidos: `Analista`, `Supervisor` y `Administrador`. Para dar de baja a alguien, cambiar `activo` a `FALSE` y revocar sus sesiones; no borrar perfiles con gestiones asociadas.

## 7. Pruebas
Con Node.js 24, desde la raíz:
```bash
npm test
```
El script ejecuta:
```bash
node --test src/*.test.mjs
```
El README del cierre del Avance 9 informa 68/68 pruebas automatizadas aprobadas en `main`. Ese resultado corresponde al estado documentado y debe volver a comprobarse después de cualquier cambio. Las pruebas automatizadas no sustituyen verificaciones reales de Supabase, Vercel, RLS ni pruebas de usuario.

## 8. Advertencia sobre servidor local
```bash
npm run dev
```
ejecuta `node src/local.mjs`, que utiliza `node:sqlite`, `src/datos.sql` y la lógica local de la PoC del Avance 7. **No representa el entorno integrado actual** de autenticación, autorización, eventos y gestiones conectados a Supabase. No utilizarlo como evidencia del funcionamiento local del MVP integrado.

Para validar el flujo integrado, utilizar Vercel Preview conectado a un proyecto Supabase de evaluación, con cuentas y datos ficticios autorizados.

## 9. Vercel
`vercel.json` establece `outputDirectory: src/public`, funciones para `api/gestion.mjs`, `api/auth.mjs`, `api/panel.mjs` y `api/eventos.mjs`, e incluye `src/private/panel.html` en la función del panel. También reescribe `/`, `/panel` e `/index.html` hacia `/api/panel`.

Antes de cambiar esta configuración, revisar rutas y funciones. La documentación no requiere modificar `vercel.json`.

## 10. Seguridad
1. Supabase Auth autentica.
2. La cookie `__Host-aqua_session` conserva la sesión con HttpOnly, Secure y SameSite=Lax.
3. `src/autorizacion.mjs` verifica identidad, perfil activo y rol.
4. Las API validan operaciones.
5. PostgreSQL aplica RLS y restricciones.
6. Un trigger controla transiciones y asigna auditoría.

Analista registra gestiones respaldadas y consulta las propias. Supervisor consulta todas, cierra y anula con motivo. Administrador no tiene acceso operativo a GESTION en el alcance actual.

## 11. Mantenimiento
- Revisar estado de Vercel y errores de funciones.
- Revisar autenticación, perfiles activos y permisos.
- Confirmar folio, evento, autor, fecha y estado de gestiones.
- Mantener runtime y dependencias soportadas.
- Documentar incidentes con entorno, fecha, síntoma y alcance.
- No compartir tokens ni datos sensibles en Issues.
- No ejecutar cambios manuales ni migraciones en producción sin autorización.

### Respaldos y recuperación
El responsable de Supabase debe definir frecuencia, retención, responsable, método de restauración y pruebas periódicas de recuperación según el plan contratado y la criticidad. No se afirma aquí que exista un calendario aprobado: debe confirmarse con el administrador del proyecto.

Antecedente del Avance 9: se generó un respaldo lógico con `pg_dump` y se comprobó su catálogo con `pg_restore --list`. **No se probó una restauración completa.** Procedimiento propuesto:
1. Generar el respaldo y guardarlo cifrado fuera del repositorio.
2. Restaurarlo en un proyecto aislado, nunca sobre producción.
3. Comprobar cantidades de perfiles, eventos y gestiones, y que RLS siga habilitado.
4. Registrar fecha, responsable y resultado.

Un proyecto gratuito de Supabase puede pausarse (ocurrió durante el Avance 9); se reactiva desde su consola con **Resume project**.

### Gestión de incidentes
| Paso | Acción |
|---|---|
| 1. Registrar | Fecha, entorno, síntoma, rol afectado y alcance, sin datos sensibles. |
| 2. Clasificar | Crítico (exposición de credenciales o datos, acceso indebido), alto (no se puede registrar o consultar) o menor (usabilidad). |
| 3. Contener | Desactivar perfiles, revocar sesiones, rotar contraseñas o claves; usar el procedimiento manual si el servicio no está disponible. |
| 4. Corregir | Rama propia, pruebas y Pull Request. Revertir en Vercel solo con autorización. |
| 5. Verificar y cerrar | Repetir pruebas, informar a los afectados y documentar la causa. |

## 12. Limitaciones conocidas
- `npm run dev` ejecuta la PoC local SQLite, no el MVP integrado.
- La API limita el listado de gestiones a 100 registros y la vista no pagina.
- No existe ingesta automática de CSV/Excel.
- No hay conexión directa a DGA o LI-COR.
- No se emiten tickets externos.
- No hay funciones operativas de administración de usuarios.
- Las pruebas automatizadas no son auditoría de seguridad.

## 13. Referencias
- [Arquitectura actual](arquitectura.md)
- [Arquitectura PoC Avance 7](arquitectura-poc-avance7.md)
- [Permisos y seguridad](permisos.md)
- [Robustecimiento](robustecimiento.md)
- [Pruebas](pruebas.md)
- [Validación](validacion.md)
- [Roadmap](roadmap.md)
- [Continuidad organizacional](continuidad-organizacional.md)
