
-- =================================================
-- Aqua Trace - Equipo 7
-- Avance 9
-- Preparacion del entorno de evaluacion del MVP
-- Responsable: Felipe Hernandez
-- Fecha de ejecucion: 12 de diciembre de 2026
-- Version de referencia: cb4e7e0
-- =================================================
--
-- Registro de consultas y comprobaciones 22 a 31
-- realizadas durante la preparacion del Avance 9.
--
-- Resultados obtenidos:
-- Cinco cuentas de participantes configuradas.
-- Una cuenta independiente de pruebas QA.
-- Nueve cuentas activas y confirmadas.
-- Diecinueve gestiones historicas conservadas
-- en cantidad y distribucion de estados.
-- Doce controles SQL satisfactorios.
--
-- Las consultas 22, 25 y 26 son de solo lectura.
-- Las consultas 23 y 24 modifican public.perfil.
--
-- Las consultas de escritura se conservan
-- comentadas para evitar ejecuciones accidentales.
--
-- Los resultados corresponden a la fecha indicada.
-- No se espera que los conteos permanezcan iguales
-- despues de ejecutar nuevas pruebas o sesiones.
--
-- Este archivo no contiene contrasenas,
-- claves secretas ni UUID de usuarios.


-- =================================================
-- CONSULTA 22
-- Disponibilidad de cuentas Avance 9
-- =================================================

SELECT
    u.id AS id_usuario,
    u.email,
    p.nombre,
    p.rol,
    p.activo,
    (
        SELECT COUNT(*)
        FROM public.gestion g
        WHERE g.id_usuario = u.id
    ) AS gestiones_registradas
FROM auth.users u
LEFT JOIN public.perfil p
    ON p.id_usuario = u.id
WHERE LOWER(u.email) IN (
    'aqua.u01.avance9@example.com',
    'aqua.u02.avance9@example.com',
    'aqua.u03.avance9@example.com',
    'aqua.u04.avance9@example.com',
    'aqua.u05.avance9@example.com'
)
ORDER BY u.email;

-- Resultado inicial: cero registros.
-- Resultado posterior a la consulta 23:
-- cinco perfiles Analista activos, sin gestiones.


-- =================================================
-- CONSULTA 23
-- Asignacion de perfiles Avance 9
-- =================================================

-- RESPALDO HISTORICO.
-- No ejecutar nuevamente sin revisar el entorno.

/*

DO $$
DECLARE
    cantidad INTEGER;
BEGIN

    SELECT COUNT(*)
    INTO cantidad
    FROM auth.users
    WHERE LOWER(email) IN (
        'aqua.u01.avance9@example.com',
        'aqua.u02.avance9@example.com',
        'aqua.u03.avance9@example.com',
        'aqua.u04.avance9@example.com',
        'aqua.u05.avance9@example.com'
    )
    AND email_confirmed_at IS NOT NULL;

    IF cantidad <> 5 THEN
        RAISE EXCEPTION
            'Deben existir cinco cuentas confirmadas.';
    END IF;

    INSERT INTO public.perfil (
        id_usuario,
        nombre,
        rol,
        activo
    )
    SELECT
        u.id,
        datos.nombre,
        'Analista',
        TRUE
    FROM auth.users u
    JOIN (
        VALUES
            ('aqua.u01.avance9@example.com', 'Evaluación U01'),
            ('aqua.u02.avance9@example.com', 'Evaluación U02'),
            ('aqua.u03.avance9@example.com', 'Evaluación U03'),
            ('aqua.u04.avance9@example.com', 'Evaluación U04'),
            ('aqua.u05.avance9@example.com', 'Evaluación U05')
    ) AS datos(email, nombre)
        ON LOWER(u.email) = datos.email
    ON CONFLICT (id_usuario) DO NOTHING;

    SELECT COUNT(*)
    INTO cantidad
    FROM auth.users u
    JOIN public.perfil p
        ON p.id_usuario = u.id
    JOIN (
        VALUES
            ('aqua.u01.avance9@example.com', 'Evaluación U01'),
            ('aqua.u02.avance9@example.com', 'Evaluación U02'),
            ('aqua.u03.avance9@example.com', 'Evaluación U03'),
            ('aqua.u04.avance9@example.com', 'Evaluación U04'),
            ('aqua.u05.avance9@example.com', 'Evaluación U05')
    ) AS datos(email, nombre)
        ON LOWER(u.email) = datos.email
    WHERE p.rol = 'Analista'
      AND p.activo = TRUE
      AND p.nombre = datos.nombre;

    IF cantidad <> 5 THEN
        RAISE EXCEPTION
            'No se pudo verificar los cinco perfiles.';
    END IF;

END $$;

*/

-- Resultado: cinco perfiles configurados.
-- No se sobrescribieron perfiles existentes.


-- =================================================
-- CONSULTA 24
-- Asignacion de perfil QA Avance 9
-- =================================================

-- RESPALDO HISTORICO.
-- No ejecutar nuevamente sin revisar el entorno.

/*

DO $$
DECLARE
    usuario_qa UUID;
BEGIN

    SELECT id
    INTO STRICT usuario_qa
    FROM auth.users
    WHERE LOWER(email) = 'aqua.qa.avance9@example.com'
      AND email_confirmed_at IS NOT NULL;

    INSERT INTO public.perfil (
        id_usuario,
        nombre,
        rol,
        activo
    )
    VALUES (
        usuario_qa,
        'Evaluación QA',
        'Analista',
        TRUE
    )
    ON CONFLICT (id_usuario) DO NOTHING;

    IF NOT EXISTS (
        SELECT 1
        FROM public.perfil
        WHERE id_usuario = usuario_qa
          AND nombre = 'Evaluación QA'
          AND rol = 'Analista'
          AND activo = TRUE
    ) THEN
        RAISE EXCEPTION
            'El perfil QA no tiene la configuración esperada.';
    END IF;

END $$;

*/

-- Resultado: perfil QA activo y autorizado.
-- Cuenta destinada a pruebas tecnicas.


-- =================================================
-- CONSULTA 25
-- Verificacion consolidada de cuentas
-- =================================================

SELECT
    u.email,
    p.nombre,
    p.rol,
    p.activo,
    u.email_confirmed_at IS NOT NULL
        AS correo_confirmado,
    u.last_sign_in_at IS NOT NULL
        AS inicio_sesion_previo,
    (
        SELECT COUNT(*)
        FROM public.gestion g
        WHERE g.id_usuario = u.id
    ) AS gestiones_registradas
FROM auth.users u
LEFT JOIN public.perfil p
    ON p.id_usuario = u.id
ORDER BY u.email;

-- Resultado registrado el 12 de diciembre:
--
-- Analista B: 2 gestiones.
-- Analista Demo: 17 gestiones.
-- Evaluacion QA: 0 gestiones.
-- Evaluacion U01: 0 gestiones.
-- Evaluacion U02: 0 gestiones.
-- Evaluacion U03: 0 gestiones.
-- Evaluacion U04: 0 gestiones.
-- Evaluacion U05: 0 gestiones.
-- Supervisor Demo: 0 gestiones.
--
-- Nueve cuentas activas y confirmadas.
-- Seis cuentas nuevas sin inicio de sesion previo.


-- =================================================
-- CONSULTA 26
-- Verificacion posterior a reactivacion
-- =================================================

WITH controles AS (

    SELECT
        '01 - Gestiones totales' AS control,
        COUNT(*)::TEXT AS obtenido,
        '19' AS esperado
    FROM public.gestion

    UNION ALL

    SELECT
        '02 - Gestiones registradas',
        COUNT(*)::TEXT,
        '15'
    FROM public.gestion
    WHERE estado = 'Registrada'

    UNION ALL

    SELECT
        '03 - Gestiones cerradas',
        COUNT(*)::TEXT,
        '1'
    FROM public.gestion
    WHERE estado = 'Cerrada'

    UNION ALL

    SELECT
        '04 - Gestiones anuladas',
        COUNT(*)::TEXT,
        '3'
    FROM public.gestion
    WHERE estado = 'Anulada'

    UNION ALL

    SELECT
        '05 - Persistencia y auditoria',
        COUNT(*)::TEXT,
        '1'
    FROM public.gestion g
    JOIN public.perfil creador
        ON creador.id_usuario = g.id_usuario
    JOIN public.perfil actualizador
        ON actualizador.id_usuario = g.actualizado_por
    WHERE g.folio =
        '9ee1033c-eed4-4e26-86c2-72efc0017217'::UUID
      AND g.id_evento = 7001
      AND g.estado = 'Anulada'
      AND g.motivo_anulacion =
          'Registro ficticio utilizado para validar producción.'
      AND creador.rol = 'Analista'
      AND actualizador.rol = 'Supervisor'
      AND g.fecha_actualizacion >= g.fecha_hora

    UNION ALL

    SELECT
        '06 - Registros invalidos',
        COUNT(*)::TEXT,
        '0'
    FROM public.gestion
    WHERE folio IN (
        '811e080a-846b-47c7-807d-45b003a895fa'::UUID,
        '5f5f8252-f4e9-46b8-92db-73b83cd12c16'::UUID
    )

    UNION ALL

    SELECT
        '07 - Tablas con RLS',
        COUNT(*)::TEXT,
        '3'
    FROM pg_class c
    JOIN pg_namespace n
        ON n.oid = c.relnamespace
    WHERE n.nspname = 'public'
      AND c.relname IN ('perfil', 'evento', 'gestion')
      AND c.relrowsecurity = TRUE

    UNION ALL

    SELECT
        '08 - Politicas RLS existentes',
        COUNT(*)::TEXT,
        '5'
    FROM pg_policies
    WHERE schemaname = 'public'
      AND (tablename, policyname, cmd) IN (
        ('perfil', 'perfil_consulta_propia', 'SELECT'),
        ('evento', 'evento_consulta_operativa', 'SELECT'),
        ('gestion', 'gestion_consulta_por_rol', 'SELECT'),
        ('gestion', 'gestion_creacion_analista', 'INSERT'),
        ('gestion', 'gestion_actualizacion_supervisor', 'UPDATE')
    )

    UNION ALL

    SELECT
        '09 - Permiso DELETE anon',
        has_table_privilege(
            'anon', 'public.gestion', 'DELETE'
        )::TEXT,
        'false'

    UNION ALL

    SELECT
        '10 - Permiso DELETE authenticated',
        has_table_privilege(
            'authenticated', 'public.gestion', 'DELETE'
        )::TEXT,
        'false'

    UNION ALL

    SELECT
        '11 - Permiso TRUNCATE anon',
        has_table_privilege(
            'anon', 'public.gestion', 'TRUNCATE'
        )::TEXT,
        'false'

    UNION ALL

    SELECT
        '12 - Permiso TRUNCATE authenticated',
        has_table_privilege(
            'authenticated', 'public.gestion', 'TRUNCATE'
        )::TEXT,
        'false'
)

SELECT
    control,
    obtenido,
    esperado,
    CASE
        WHEN obtenido = esperado THEN 'SATISFACTORIO'
        ELSE 'REVISAR'
    END AS resultado
FROM controles
ORDER BY control;

-- Resultado obtenido: 12/12 satisfactorios.


-- =================================================
-- LIMITACIONES
-- =================================================
--
-- La revision de las gestiones historicas
-- considera cantidades, estados y un registro
-- de referencia.
--
-- La existencia de las politicas RLS no acredita
-- por si sola el funcionamiento de todos los
-- permisos efectivos.
--
-- Estas comprobaciones corresponden a la
-- preparacion del entorno de evaluacion.
--
-- No sustituyen las 25 pruebas del MVP
-- definidas en docs/pruebas.md.
--
-- Evidencias:
-- docs/evidencias/AVANCE 9/PREPARACION/README.md
-- =================================================

-- =================================================
-- CONSULTA 27
-- Asignacion de perfil Smoke
-- =================================================

-- Registro historico de una operacion ya ejecutada.
-- Cuenta: aqua.smoke.avance9@example.com
-- Perfil asignado: Analista activo.
-- Cuenta reservada para la prueba P09-16.
-- No repetir la operacion de escritura.


-- =================================================
-- CONSULTA 28
-- Verificacion consolidada de cuentas
-- =================================================

SELECT
    COUNT(*) AS usuarios_totales,
    COUNT(*) FILTER (
        WHERE u.email_confirmed_at IS NOT NULL
    ) AS correos_confirmados,
    COUNT(*) FILTER (
        WHERE p.activo = TRUE
    ) AS perfiles_activos
FROM auth.users u
LEFT JOIN public.perfil p
    ON p.id_usuario = u.id;

-- Resultado historico:
-- 10 usuarios.
-- 10 correos confirmados.
-- 10 perfiles activos.


-- =================================================
-- CONSULTA 29
-- Registro historico previo a la migracion 003
-- =================================================

-- Eventos: 2.
-- Gestiones: 19.
-- Perfiles: 10.
-- Usuarios: 10.
-- Eventos adicionales: 0.
-- Columnas nuevas: 0.
-- Tablas con RLS: 3.
-- Politicas RLS: 5.


-- =================================================
-- CONSULTA 30
-- Verificacion del motor PostgreSQL
-- =================================================

SELECT
    current_setting('server_version') AS version,
    current_database() AS base_datos;

-- Resultado historico:
-- PostgreSQL 17.12.
-- Base de datos postgres.


-- =================================================
-- CONSULTA 31
-- Control consolidado de la migracion SQL 003
-- =================================================

SELECT
    (SELECT COUNT(*) FROM public.evento)
        AS eventos_totales,

    (SELECT COUNT(*) FROM public.evento
     WHERE id_evento BETWEEN 7003 AND 7005)
        AS eventos_nuevos,

    (SELECT COUNT(*) FROM public.gestion)
        AS gestiones_totales,

    (SELECT COUNT(*) FROM public.perfil)
        AS perfiles_totales,

    (SELECT COUNT(*) FROM auth.users)
        AS usuarios_totales,

    (SELECT COUNT(*)
     FROM information_schema.columns
     WHERE table_schema = 'public'
       AND table_name = 'evento'
       AND column_name IN (
           'codigo_obra',
           'fecha_evento',
           'valor_medido',
           'limite',
           'valor_dga',
           'valor_licor',
           'unidad_medida',
           'prioridad'
       ))
        AS columnas_nuevas,

    (SELECT COUNT(*)
     FROM pg_tables
     WHERE schemaname = 'public'
       AND tablename IN (
           'perfil', 'evento', 'gestion'
       )
       AND rowsecurity = TRUE)
        AS tablas_rls,

    (SELECT COUNT(*)
     FROM pg_policies
     WHERE schemaname = 'public'
       AND tablename IN (
           'perfil', 'evento', 'gestion'
       ))
        AS politicas_rls;

-- Resultado posterior a la migracion:
-- Eventos totales: 5.
-- Eventos nuevos: 3.
-- Gestiones: 19.
-- Perfiles: 10.
-- Usuarios: 10.
-- Columnas nuevas: 8.
-- Tablas con RLS: 3.
-- Politicas RLS: 5.


-- =================================================
-- Verificacion de restricciones incorporadas
-- =================================================

SELECT
    conname AS restriccion,
    convalidated AS validada
FROM pg_constraint
WHERE conrelid = 'public.evento'::regclass
  AND conname IN (
      'evento_prioridad_valida',
      'evento_respaldo_completo_mvp'
  )
ORDER BY conname;

-- Resultado: dos restricciones validadas.


-- =================================================
-- Registro de ejecucion de la migracion 003
-- =================================================

-- Archivo original: db/003_eventos_mvp.sql
-- Commit de referencia: e5c119f
-- Migracion: 003_eventos_mvp
-- Identificador: 20261213024024
-- Estado: aplicada correctamente.
--
-- Respaldo previo generado mediante pg_dump.
-- Catalogo verificado mediante pg_restore --list.
-- Restauracion completa no ejecutada.
--
-- Se verifico mediante huellas digitales:
-- Integridad de las 19 gestiones.
-- Integridad de los 10 perfiles.
-- Conservacion de identificadores de usuarios.
-- Conservacion de campos originales de eventos.
-- Conservacion de politicas RLS y privilegios.
--
-- Los conteos corresponden al momento de la
-- migracion y pueden variar durante las pruebas.
--
-- Las consultas activas de este bloque son
-- exclusivamente de lectura.
--
-- No ejecutar nuevamente la migracion 003.
-- =================================================
