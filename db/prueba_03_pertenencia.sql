BEGIN;

-- Utilizar temporalmente el segundo perfil
-- como Analista para comprobar la pertenencia.
-- El ROLLBACK restaurará su rol original.

DO $$
BEGIN
    UPDATE public.perfil
    SET rol = 'Analista'
    WHERE id_usuario =
        'd471dc97-3602-4f52-b22c-5b9c333d118b'
    AND rol = 'Supervisor'
    AND activo = TRUE;

    IF NOT FOUND THEN
        RAISE EXCEPTION
            'No se encontró el Supervisor de prueba.';
    END IF;
END;
$$;

SET LOCAL ROLE authenticated;

DO $$
DECLARE
    analista_1 UUID :=
        'd19f546b-2cae-4030-8f31-b008f3d027d6';

    analista_2 UUID :=
        'd471dc97-3602-4f52-b22c-5b9c333d118b';

    folio_1 UUID := gen_random_uuid();
    folio_2 UUID := gen_random_uuid();

    cantidad_inicial BIGINT;
    cantidad_final BIGINT;

BEGIN

    -- Establecer identidad del primer Analista.

    PERFORM set_config(
        'request.jwt.claim.sub',
        analista_1::text,
        true
    );

    PERFORM set_config(
        'request.jwt.claims',
        jsonb_build_object(
            'sub', analista_1,
            'role', 'authenticated'
        )::text,
        true
    );

    SELECT COALESCE(SUM(cantidad), 0)
    INTO cantidad_inicial
    FROM public.resumen_gestiones()
    WHERE id_evento = 7001
    AND accion = 'Validar evento'
    AND resultado = 'Sin ticket'
    AND estado = 'Registrada';

    INSERT INTO public.gestion (
        folio, id_evento, accion,
        resultado, comentario
    )
    VALUES (
        folio_1, 7001, 'Validar evento',
        'Sin ticket', 'Gestión del Analista 1'
    );

    -- Establecer identidad del segundo Analista.

    PERFORM set_config(
        'request.jwt.claim.sub',
        analista_2::text,
        true
    );

    PERFORM set_config(
        'request.jwt.claims',
        jsonb_build_object(
            'sub', analista_2,
            'role', 'authenticated'
        )::text,
        true
    );

    INSERT INTO public.gestion (
        folio, id_evento, accion,
        resultado, comentario
    )
    VALUES (
        folio_2, 7001, 'Validar evento',
        'Sin ticket', 'Gestión del Analista 2'
    );

    -- Prueba 1: pertenencia del segundo Analista.

    IF NOT EXISTS (
        SELECT 1 FROM public.gestion
        WHERE folio = folio_2
    ) OR EXISTS (
        SELECT 1 FROM public.gestion
        WHERE folio = folio_1
    ) THEN
        RAISE EXCEPTION
            'Falló la pertenencia del segundo Analista.';
    END IF;

    -- Volver a la identidad del primer Analista.

    PERFORM set_config(
        'request.jwt.claim.sub',
        analista_1::text,
        true
    );

    PERFORM set_config(
        'request.jwt.claims',
        jsonb_build_object(
            'sub', analista_1,
            'role', 'authenticated'
        )::text,
        true
    );

    -- Prueba 2: consultar su gestión propia.

    IF NOT EXISTS (
        SELECT 1 FROM public.gestion
        WHERE folio = folio_1
        AND id_usuario = analista_1
    ) THEN
        RAISE EXCEPTION
            'No se pudo consultar la gestión propia.';
    END IF;

    -- Prueba 3: impedir consultar una gestión ajena.

    IF EXISTS (
        SELECT 1 FROM public.gestion
        WHERE folio = folio_2
    ) THEN
        RAISE EXCEPTION
            'Se permitió consultar una gestión ajena.';
    END IF;

    -- Prueba 4: proteger el perfil ajeno.

    IF EXISTS (
        SELECT 1 FROM public.perfil
        WHERE id_usuario = analista_2
    ) THEN
        RAISE EXCEPTION
            'Se permitió consultar un perfil ajeno.';
    END IF;

    -- Prueba 5: permitir el resumen operativo.

    SELECT COALESCE(SUM(cantidad), 0)
    INTO cantidad_final
    FROM public.resumen_gestiones()
    WHERE id_evento = 7001
    AND accion = 'Validar evento'
    AND resultado = 'Sin ticket'
    AND estado = 'Registrada';

    IF cantidad_final <> cantidad_inicial + 2 THEN
        RAISE EXCEPTION
            'El resumen operativo es incorrecto.';
    END IF;

    PERFORM set_config(
        'aquatrace.resultado_prueba',
        '5 de 5 pruebas de pertenencia y resumen aprobadas',
        true
    );

END;
$$;

SELECT current_setting(
    'aquatrace.resultado_prueba'
) AS resultado;

-- Restaurar perfiles y revertir gestiones de prueba.

ROLLBACK;
