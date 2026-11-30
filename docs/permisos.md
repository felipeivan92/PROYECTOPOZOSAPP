

# Permisos · Aqua Trace

**Equipo:** 7  
**Avance:** 8  
**Responsable de seguridad:** Felipe Hernández  
**Última actualización:** 30 de noviembre de 2026  
**Estado:** Seguridad implementada, integrada y validada en producción. Pruebas independientes incorporadas, con limitaciones documentadas. Validación de producción completada con 13 comprobaciones satisfactorias.


## 1. Alcance

La seguridad se aplica sobre el objeto GESTION, correspondiente al registro de decisiones sobre eventos de monitoreo de pozos, y sus tablas asociadas: perfil y evento.

El objetivo es garantizar que cada usuario pueda ejecutar únicamente las acciones autorizadas según su rol, conservando la trazabilidad de las decisiones registradas.

## 2. Matriz de roles y permisos

| Rol | Crear | Consultar | Actualizar | Dar de baja |
| --- | --- | --- | --- | --- |
| Analista (quien registra y resuelve) | Solo los propios. Registra decisiones sobre eventos de monitoreo. | Solo los propios. Consulta el detalle de sus gestiones. | Ninguno. Conserva la integridad de la decisión original. | Ninguno. No está autorizado para anular gestiones. |
| Supervisor (quien supervisa) | Ninguno. Su función es supervisar las decisiones registradas. | Todos. Revisa las gestiones de los analistas. | Todos. Puede cerrar las gestiones sin alterar la decisión original. | Todos. Puede anular gestiones justificadamente. |
| Administrador (quien administra) | Ninguno. No interviene en la operación. | Ninguno sobre GESTION. La administración de usuarios queda fuera del alcance. | Ninguno. No modifica decisiones operativas. | Ninguno. No interviene en la anulación de gestiones. |
| Usuario no autenticado | Ninguno. Requiere autenticación. | Ninguno. Protege la información interna. | Ninguno. Impide modificaciones no autorizadas. | Ninguno. Impide anulaciones no autorizadas. |

### Consideraciones

- El Analista reúne las funciones de registro y resolución de eventos.
- El Analista y el Supervisor pueden consultar un resumen operativo agregado sin acceder a detalles restringidos mediante dicho resumen.
- El Supervisor puede modificar únicamente el estado y el motivo de anulación.
- Los campos de auditoría son asignados automáticamente por la base de datos.
- La administración de usuarios queda fuera del alcance funcional del presente avance.
- Los usuarios inactivos no tienen acceso a las operaciones.
- No se permite la eliminación física de gestiones.
- La matriz fue aceptada por el equipo según lo informado en el documento de robustecimiento funcional.

### Estados permitidos

| Estado inicial | Estado final | Rol autorizado |
| --- | --- | --- |
| Sin registro | Registrada | Analista |
| Registrada | Cerrada | Supervisor |
| Registrada | Anulada | Supervisor |
| Cerrada | Anulada | Supervisor |

El estado Anulada es definitivo. Toda anulación debe incluir una justificación.

## 3. Arquitectura de seguridad

El sistema aplica el principio de denegación por defecto mediante tres niveles de protección:

1. Autenticación mediante Supabase Auth y cookies seguras.
2. Verificación de identidad, rol y pertenencia del registro en el servidor.
3. Políticas de seguridad a nivel de fila (RLS), restricciones y permisos mínimos en PostgreSQL.

### Componentes implementados

| Componente | Archivo | Función |
| --- | --- | --- |
| Conexión con Supabase | src/supabase.mjs | Comunicación con los servicios de autenticación y datos. |
| Autenticación | src/auth.mjs | Inicio, verificación y cierre de sesión. |
| Gestión de sesión | src/sesion.mjs | Administración de cookies y comprobación del origen de solicitudes. |
| Autorización | src/autorizacion.mjs | Verificación de identidad, perfil activo y rol operativo. |
| API de autenticación | api/auth.mjs | Control de solicitudes de autenticación. |
| Panel privado | api/panel.mjs | Entrega de la interfaz únicamente a usuarios autorizados. |
| API de gestión | api/gestion.mjs | Integración de las operaciones CRUD con la autorización compartida. |
| Operaciones REST | src/gestion-rest.mjs | Validación de datos, permisos y operaciones sobre GESTION. |
| Esquema inicial | db/001_esquema_inicial.sql | Definición de tablas y restricciones. |
| Políticas de seguridad | db/002_seguridad_y_validaciones.sql | RLS, permisos mínimos, auditoría y resumen operativo. |

### Protección de rutas

Las rutas principales de acceso al panel se configuran en vercel.json y se dirigen al controlador api/panel.mjs.

El controlador comprueba la sesión, el perfil activo y el rol del usuario antes de entregar src/private/panel.html.

El formulario público original fue retirado para evitar accesos alternativos a la interfaz interna.

El ocultamiento o deshabilitación de botones en el navegador no constituye el mecanismo principal de seguridad. Los permisos se verifican nuevamente en el servidor y en la base de datos.

## 4. Políticas de acceso (RLS)

### Políticas versionadas

| Tabla | RLS | Política | Operación |
| --- | --- | --- | --- |
| perfil | Habilitado | perfil_consulta_propia | SELECT |
| evento | Habilitado | evento_consulta_operativa | SELECT |
| gestion | Habilitado | gestion_consulta_por_rol | SELECT |
| gestion | Habilitado | gestion_creacion_analista | INSERT |
| gestion | Habilitado | gestion_actualizacion_supervisor | UPDATE |

### Alcance de las políticas

- Cada usuario autenticado puede consultar únicamente su propio perfil activo.
- Los roles operativos Analista y Supervisor pueden consultar eventos.
- El Analista consulta y registra únicamente sus propias gestiones.
- El Supervisor consulta todas las gestiones y puede actualizar su estado.
- El Administrador no tiene acceso operativo a GESTION.
- Los usuarios anónimos no poseen permisos sobre las tablas.
- No se concede permiso de eliminación física.

### 4.1. Habilitación de RLS y denegación por defecto

```sql
ALTER TABLE public.perfil ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.evento ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.gestion ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE
    public.perfil,
    public.evento,
    public.gestion
FROM PUBLIC, anon, authenticated;
```

### 4.2. Permisos mínimos por columna

```sql
GRANT SELECT ON public.perfil TO authenticated;
GRANT SELECT ON public.evento TO authenticated;
GRANT SELECT ON public.gestion TO authenticated;

GRANT INSERT (
    folio,
    id_evento,
    accion,
    resultado,
    comentario
)
ON public.gestion TO authenticated;

GRANT UPDATE (
    estado,
    motivo_anulacion
)
ON public.gestion TO authenticated;
```

Los permisos anteriores se encuentran sujetos a las políticas RLS.

La identidad, estado inicial, fecha y campos de auditoría no pueden ser asignados libremente por el usuario durante las operaciones de gestión.

### 4.3. Consulta del perfil propio

```sql
CREATE POLICY perfil_consulta_propia
ON public.perfil
FOR SELECT
TO authenticated
USING (
    id_usuario = (SELECT auth.uid())
    AND activo = TRUE
);
```

### 4.4. Consulta de eventos

```sql
CREATE POLICY evento_consulta_operativa
ON public.evento
FOR SELECT
TO authenticated
USING (
    EXISTS (
        SELECT 1
        FROM public.perfil p
        WHERE p.id_usuario = (SELECT auth.uid())
        AND p.activo = TRUE
        AND p.rol IN ('Analista', 'Supervisor')
    )
);
```

### 4.5. Consulta de gestiones según rol

```sql
CREATE POLICY gestion_consulta_por_rol
ON public.gestion
FOR SELECT
TO authenticated
USING (
    EXISTS (
        SELECT 1
        FROM public.perfil p
        WHERE p.id_usuario = (SELECT auth.uid())
        AND p.activo = TRUE
        AND (
            p.rol = 'Supervisor'
            OR (
                p.rol = 'Analista'
                AND gestion.id_usuario = p.id_usuario
            )
        )
    )
);
```

### 4.6. Registro de gestiones por el Analista

```sql
CREATE POLICY gestion_creacion_analista
ON public.gestion
FOR INSERT
TO authenticated
WITH CHECK (
    id_usuario = (SELECT auth.uid())
    AND estado = 'Registrada'
    AND fecha_actualizacion IS NULL
    AND actualizado_por IS NULL
    AND motivo_anulacion IS NULL

    AND EXISTS (
        SELECT 1
        FROM public.perfil p
        WHERE p.id_usuario = (SELECT auth.uid())
        AND p.activo = TRUE
        AND p.rol = 'Analista'
    )

    AND EXISTS (
        SELECT 1
        FROM public.evento e
        WHERE e.id_evento = gestion.id_evento
        AND e.respaldo_suficiente = TRUE
    )
);
```

### 4.7. Actualización exclusiva del Supervisor

```sql
CREATE POLICY gestion_actualizacion_supervisor
ON public.gestion
FOR UPDATE
TO authenticated
USING (
    EXISTS (
        SELECT 1
        FROM public.perfil p
        WHERE p.id_usuario = (SELECT auth.uid())
        AND p.activo = TRUE
        AND p.rol = 'Supervisor'
    )
)
WITH CHECK (
    EXISTS (
        SELECT 1
        FROM public.perfil p
        WHERE p.id_usuario = (SELECT auth.uid())
        AND p.activo = TRUE
        AND p.rol = 'Supervisor'
    )
);
```

### 4.8. Control de transiciones y auditoría

```sql
CREATE FUNCTION public.validar_transicion_gestion()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = ''
AS $$
BEGIN

    IF auth.uid() IS NULL THEN
        RAISE EXCEPTION 'Usuario no autenticado.'
            USING ERRCODE = '42501';
    END IF;

    IF (
        (
            OLD.estado = 'Registrada'
            AND NEW.estado IN ('Cerrada', 'Anulada')
        )
        OR (
            OLD.estado = 'Cerrada'
            AND NEW.estado = 'Anulada'
        )
    ) IS NOT TRUE THEN

        RAISE EXCEPTION
            'La transición de estado no está permitida.'
            USING ERRCODE = '23514';

    END IF;

    NEW.fecha_actualizacion := NOW();
    NEW.actualizado_por := auth.uid();

    RETURN NEW;

END;
$$;

CREATE TRIGGER gestion_control_transicion
BEFORE UPDATE ON public.gestion
FOR EACH ROW
EXECUTE FUNCTION public.validar_transicion_gestion();

REVOKE ALL
ON FUNCTION public.validar_transicion_gestion()
FROM PUBLIC, anon, authenticated;
```

### 4.9. Resumen operativo restringido

El resumen operativo permite consultar cantidades agrupadas por evento, acción, resultado y estado.

No devuelve folios, identidades ni comentarios.

```sql
CREATE FUNCTION public.resumen_gestiones()
RETURNS TABLE (
    id_evento INTEGER,
    accion TEXT,
    resultado TEXT,
    estado TEXT,
    cantidad BIGINT
)
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$

    SELECT
        g.id_evento,
        g.accion,
        g.resultado,
        g.estado,
        COUNT(*)
    FROM public.gestion g
    WHERE EXISTS (
        SELECT 1
        FROM public.perfil p
        WHERE p.id_usuario = auth.uid()
        AND p.activo = TRUE
        AND p.rol IN ('Analista', 'Supervisor')
    )
    GROUP BY
        g.id_evento,
        g.accion,
        g.resultado,
        g.estado;

$$;

REVOKE ALL
ON FUNCTION public.resumen_gestiones()
FROM PUBLIC, anon, authenticated;

GRANT EXECUTE
ON FUNCTION public.resumen_gestiones()
TO authenticated;
```

### Código fuente de las políticas

La implementación completa se encuentra en:

- [Esquema inicial](../db/001_esquema_inicial.sql)
- [Seguridad y validaciones](../db/002_seguridad_y_validaciones.sql)

Los bloques SQL anteriores documentan la implementación versionada. No deben ejecutarse nuevamente sobre una base de datos previamente configurada sin revisar su estado.


- La integración funcional hacia dev y main fue completada mediante los Pull Requests 30 y 31.


## 5. Gestión de credenciales

- Las variables de entorno se administran fuera del repositorio.
- La conexión utiliza la clave publicable de Supabase y la sesión del usuario.
- Las claves secretas y contraseñas no deben exponerse en el navegador ni en el repositorio.
- Las cookies de sesión utilizan los atributos HttpOnly, Secure y SameSite.
- La administración de las cuentas de prueba corresponde a Felipe Hernández.
- Los datos y las cuentas de evaluación son ficticios.
- Las credenciales de evaluación se entregarán a la profesora por correo electrónico.
- La revisión independiente de credenciales no identificó secretos reales dentro del alcance revisado. Se mantiene la limitación de cobertura del historial Git.


### 5.1. Perfiles de evaluación

| Perfil | Rol | Estado |
| --- | --- | --- |
| Analista Demo | Analista | Activo |
| Analista B | Analista | Activo |
| Supervisor Demo | Supervisor | Activo |

La incorporación del segundo Analista permite
comprobar el aislamiento de registros entre usuarios
que poseen el mismo rol.

Esta cuenta no constituye un nuevo rol ni modifica
la matriz de permisos definida anteriormente.

Evidencia:

- [A8_25 - Configuración del segundo Analista](evidencias/avance8/A8_25_configuracion_analista_b.png)

## 6. Verificación técnica

### 6.1. Pruebas automatizadas de seguridad

Durante el desarrollo inicial se ejecutaron las
siguientes pruebas automatizadas:

| Grupo | Ejecutadas | Aprobadas | Fallidas |
| --- | --- | --- | --- |
| Autenticación | 8 | 8 | 0 |
| Protección del panel | 7 | 7 | 0 |
| Autorización compartida | 9 | 9 | 0 |
| Total | 24 | 24 | 0 |

[Ejecución inicial de referencia](https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/46114376018)

Posteriormente se incorporaron dos pruebas adicionales
para verificar el acceso autorizado al panel privado
con los perfiles Analista y Supervisor.

Estas pruebas fueron integradas mediante el PR 24.

### 6.2. Comprobaciones de base de datos

Las comprobaciones SQL fueron realizadas directamente
en Supabase por el responsable de seguridad.

| Grupo | Ejecutadas | Aprobadas | Fallidas |
| --- | --- | --- | --- |
| RLS del Analista | 6 | 6 | 0 |
| RLS del Supervisor | 10 | 10 | 0 |
| Pertenencia y resumen operativo | 5 | 5 | 0 |
| Acceso anónimo | 5 | 5 | 0 |
| Total | 26 | 26 | 0 |

Las comprobaciones permitieron verificar:

- Asignación automática de identidad y estado.
- Creación de gestiones por el Analista.
- Prevención de duplicados por folio.
- Rechazo de eventos sin respaldo suficiente.
- Aislamiento de registros entre analistas.
- Restricciones de creación para el Supervisor.
- Cierre y anulación de gestiones.
- Conservación de la decisión original.
- Rechazo de transiciones de estado inválidas.
- Registro automático de campos de auditoría.
- Prohibición de eliminación física.
- Protección del acceso anónimo.
- Disponibilidad del resumen operativo agregado.

Las consultas y evidencias correspondientes se
encuentran versionadas en el repositorio.

| Consulta | Respaldo |
| --- | --- |
| [Pruebas del Analista](../db/prueba_01_analista.sql) | [A8_08](evidencias/avance8/A8_08_pruebas_RLS_analista.png) |
| [Pruebas del Supervisor](../db/prueba_02_supervisor.sql) | [A8_09](evidencias/avance8/A8_09_pruebas_RLS_supervisor.png) |
| [Pruebas de pertenencia](../db/prueba_03_pertenencia.sql) | [A8_10](evidencias/avance8/A8_10_pruebas_pertenencia_resumen.png) |
| [Pruebas de acceso anónimo](../db/prueba_04_acceso_anonimo.sql) | [A8_11](evidencias/avance8/A8_11_pruebas_acceso_anonimo.png) |
| [Verificación de integridad](../db/prueba_05_integridad.sql) | [A8_12](evidencias/avance8/A8_12_integridad_posterior_pruebas.png) |

La verificación de integridad posterior a las pruebas
confirmó la conservación de los perfiles originales,
los eventos y las políticas RLS, sin gestiones
temporales persistentes.

Este resultado corresponde al momento de ejecución
de las pruebas SQL, antes de incorporar las gestiones
reales de evaluación y el segundo Analista.

Las consultas se mantienen como respaldo histórico.
No deben ejecutarse nuevamente en una base de datos
compartida sin revisar sus condiciones de ejecución.

### 6.3. Integración funcional

La rama de seguridad fue integrada en
avance8/robustecimiento mediante el Pull Request
número 23.

- [PR 23 - Integración de seguridad y robustecimiento](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/23)

La versión integrada obtuvo inicialmente 54 pruebas
automatizadas aprobadas.

Posteriormente, mediante el PR 24, se incorporaron
las dos pruebas adicionales de acceso autorizado
al panel privado.

- [PR 24 - Integración del apoyo a seguridad](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/24)

El resultado de la ejecución posterior fue:

| Ejecutadas | Aprobadas | Fallidas |
| --- | --- | --- |
| 56 | 56 | 0 |

[Ejecución de GitHub Actions](https://github.com/felipeivan92/PROYECTOPOZOSAPP/actions/runs/46211391672)

Las 56 pruebas corresponden al conjunto integrado
de seguridad y robustecimiento funcional.

Las pruebas automatizadas utilizan servicios simulados
y no sustituyen las verificaciones reales de integración
ni las pruebas independientes del equipo.

### 6.4. Verificaciones reales de integración

El 28 de noviembre de 2026 se realizaron las
verificaciones de funcionamiento en Supabase
y Vercel Preview.

| ID | Verificación | Resultado |
| --- | --- | --- |
| VI-01 | Existencia y permisos de resumen_gestiones | Aprobado |
| VI-02 | Acceso sin autenticación | Aprobado |
| VI-03 | Sesión real de Analista | Aprobado |
| VI-04 | Sesión real de Supervisor | Aprobado |
| VI-05 | Cierre de sesión y persistencia | Aprobado |

| Ejecutadas | Aprobadas | Fallidas |
| --- | --- | --- |
| 5 | 5 | 0 |

Se comprobó el funcionamiento de ambos roles,
las restricciones de acceso, la persistencia
de una gestión y sus campos de auditoría.

La gestión utilizada durante las verificaciones
conservó su folio y decisión original después
del cierre y la anulación.

La auditoría permite identificar al creador
y al último usuario que actualizó la gestión.
No constituye un historial completo de cambios.

Documentos y respaldos:

- [Verificación real de integración](verificacion_integracion.md)
- [Índice de evidencias del Avance 8](evidencias/avance8/README.md)
- [Verificación del resumen operativo](../db/prueba_06_resumen_operativo.sql)
- [Verificación de persistencia y auditoría](../db/prueba_07_persistencia_auditoria.sql)


Estas verificaciones corresponden al entorno Preview
y se conservan como respaldo de la integración inicial.

### 6.5. Validación definitiva de producción

El 30 de noviembre de 2026 se verificó la versión
publicada mediante el Pull Request #31.

**Commit funcional validado:** 9f59c5e.

| Comprobación | Resultado |
| --- | --- |
| Acceso público al inicio de sesión | Satisfactorio |
| Protección del panel y de la API | Satisfactorio |
| Sesión real de Analista | Satisfactorio |
| Sesión real de Supervisor | Satisfactorio |
| Validación de datos inválidos | Satisfactorio |
| Cierre y anulación de gestiones | Satisfactorio |
| Persistencia y auditoría | Satisfactorio |
| Cierre de sesión | Satisfactorio |
| Protección de despliegues históricos | Satisfactorio |

El protocolo completo contempla 13 comprobaciones,
todas con resultados satisfactorios dentro del
alcance definido.

Se habilitó Standard Protection en Vercel para
restringir el acceso a los despliegues históricos
y Preview, manteniendo accesible el dominio
definitivo de producción.

Documentación y evidencias:

- [Validación definitiva de producción](validacion_produccion.md)
- [Evidencias de producción](evidencias/avance8/produccion/README.md)
- [Consultas SQL de producción](../db/prueba_08_validacion_produccion.sql)
- [PR 31 - Publicación definitiva](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/31)

Se mantienen las limitaciones documentadas
en las pruebas independientes PF-04 y PS-04.

Los resultados no constituyen una auditoría
exhaustiva de seguridad.



## 7. Pruebas independientes de rotura


**Responsable:** Pablo Urrutia.


Las pruebas independientes fueron realizadas por un integrante
distinto del responsable de implementar la seguridad, utilizando
la aplicación desplegada en Vercel Preview y cuentas ficticias.

Los resultados fueron incorporados mediante el Pull Request #28.

| Prueba | Resultado de la revisión | Intervalo del video |
| --- | --- | --- |
| PS-01. Acceso sin autenticación. | Satisfactorio. HTTP 303 y 401. | 00:18 - 00:50 |
| PS-02. Consulta de registros ajenos. | Satisfactorio. HTTP 200 para el propietario, 404 para otro Analista y 200 para el Supervisor. | 00:50 - 01:43 |
| PS-03. Operación no autorizada. | Satisfactorio. HTTP 403 ante una solicitud de creación realizada por el Supervisor. | 01:43 - 02:05 |
| PS-04. Revisión de credenciales expuestas. | Sin secretos detectados dentro del alcance revisado. Cobertura histórica limitada. | 02:05 - 02:30 |



El informe independiente presenta cuatro pruebas aprobadas
por su ejecutor, respaldadas mediante dieciocho capturas
de pantalla.

En la revisión de cierre se consideran satisfactorias
las pruebas PS-01, PS-02 y PS-03.

Para PS-04 se mantiene como limitación la cobertura de
la revisión del historial Git. La revisión realizada
no constituye una comprobación exhaustiva de todos
los commits del repositorio.

### Documentación y evidencias

- [Informe de pruebas independientes](pruebas-seguridad.md)
- [Evidencias gráficas](../registros/)
- [Pull Request de integración #28](https://github.com/felipeivan92/PROYECTOPOZOSAPP/pull/28)
- [Video demostrativo de seguridad](https://drive.google.com/file/d/14VuUBOnGW3WZ0Ipx7tYBuTwTI_cqT4zc/view?usp=sharing)


El video tiene una duración total aproximada de
2 minutos y 30 segundos.

La revisión visual permitió identificar las cuatro
pruebas independientes y sus referencias temporales.

Los intervalos indicados son aproximados y fueron
obtenidos mediante la revisión de fotogramas.

El video respalda los resultados de PS-01, PS-02
y PS-03. Para PS-04 se conserva la limitación
relacionada con la cobertura del historial Git.


El responsable confirmó el acceso público al video
y el cumplimiento de la duración establecida
en la pauta de evaluación.

La validación definitiva de producción fue realizada
el 30 de noviembre de 2026, obteniendo resultados
satisfactorios en las 13 comprobaciones planificadas.

Los resultados se encuentran documentados en el
[informe de validación de producción](validacion_produccion.md).



## 8. Responsabilidades

| Integrante | Responsabilidad |
| --- | --- |
| Felipe Hernández | Autenticación, autorización, políticas RLS, administración de accesos y verificación real de integración. |
| Omar Carvajal | Operaciones CRUD, validaciones funcionales e integración del robustecimiento. |
| Edgar Romero | Pruebas independientes de robustez funcional. |
| Pablo Urrutia | Pruebas independientes de seguridad. |

Las modificaciones se realizan en ramas de trabajo
independientes y se integran mediante Pull Requests
sujetos a revisión.


## 9. Seguimiento de actividades

### Actividades completadas

- [x] Implementación de autenticación.
- [x] Implementación de autorización compartida.
- [x] Definición de roles y permisos.
- [x] Implementación de políticas RLS.
- [x] Verificación de permisos y restricciones en Supabase.
- [x] Integración con el robustecimiento funcional.
- [x] Ejecución de pruebas automatizadas.
- [x] Verificación de ambos roles en Vercel Preview.
- [x] Verificación de cierre de sesión y persistencia.
- [x] Incorporación de evidencias de seguridad.
- [x] Versionamiento de consultas SQL.
- [x] Documentación de resultados de integración.
- [x] Habilitación de perfiles para pruebas independientes.
- [x] Integración de las pruebas independientes de seguridad.
- [x] Documentación de las limitaciones de PS-04.
- [x] Incorporación del enlace al video desde el README.
- [x] Preparación del protocolo de validación de producción.
- [x] Revisión visual del video de seguridad.
- [x] Identificación de intervalos de cada prueba.
- [x] Comprobación de la duración total del video.
- [x] Actualización de la bitácora de IA de seguridad.


- [x] Comprobación del acceso público al video.
- [x] Confirmación de la duración exigida por la pauta.
- [x] Integración funcional hacia dev mediante PR 30.
- [x] Publicación hacia main mediante PR 31.
- [x] Verificación de la conexión funcional con Supabase.
- [x] Revisión de acceso a despliegues anteriores.
- [x] Habilitación de Standard Protection en Vercel.
- [x] Validación definitiva de producción.
- [x] Incorporación de 20 evidencias de producción.
- [x] Respaldo de consultas SQL de producción.

### Actividades pendientes

- [ ] Completar la revisión grupal definitiva.
- [ ] Integrar el cierre documental hacia dev y main.
- [ ] Entregar las credenciales de evaluación por
  correo electrónico a la profesora.
