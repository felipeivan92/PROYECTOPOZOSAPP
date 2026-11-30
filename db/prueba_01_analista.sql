BEGIN;

-- Simular la identidad del Analista.

SET LOCAL ROLE authenticated;

SET LOCAL "request.jwt.claim.sub" =
    'd19f546b-2cae-4030-8f31-b008f3d027d6';

SET LOCAL "request.jwt.claims" =
    '{"sub":"d19f546b-2cae-4030-8f31-b008f3d027d6","role":"authenticated"}';

DO $$
DECLARE
    folio_prueba UUID := gen_random_uuid();
    registro RECORD;
    filas INTEGER;
BEGIN

    -- Prueba 1: verificar identidad.

    IF current_user <> 'authenticated'
       OR auth.uid() IS DISTINCT FROM
          'd19f546b-2cae-4030-8f31-b008f3d027d6'::uuid
    THEN
        RAISE EXCEPTION 'Identidad incorrecta.';
    END IF;

    -- Prueba 2: registrar una gestión válida.

    INSERT INTO public.gestion (
        folio,
        id_evento,
        accion,
        resultado,
        comentario
    )
    VALUES (
        folio_prueba,
        7001,
        'Validar evento',
        'Sin ticket',
        'Prueba temporal RLS del Analista'
    )
    RETURNING * INTO registro;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'No se creó la gestión.';
    END IF;

    -- Prueba 3: identidad y estado automáticos.

    IF registro.id_usuario IS DISTINCT FROM auth.uid()
       OR registro.estado IS DISTINCT FROM 'Registrada'
       OR registro.fecha_hora IS NULL
    THEN
        RAISE EXCEPTION 'Asignación automática incorrecta.';
    END IF;

    -- Prueba 4: impedir duplicados por folio.

    INSERT INTO public.gestion (
        folio,
        id_evento,
        accion,
        resultado,
        comentario
    )
    VALUES (
        folio_prueba,
        7001,
        'Validar evento',
        'Sin ticket',
        'Prueba temporal RLS del Analista'
    )
    ON CONFLICT (folio) DO NOTHING;

    GET DIAGNOSTICS filas = ROW_COUNT;

    IF filas <> 0 THEN
        RAISE EXCEPTION 'Se generó un duplicado.';
    END IF;

    -- Prueba 5: rechazar un evento sin respaldo.

    BEGIN

        INSERT INTO public.gestion (
            folio,
            id_evento,
            accion,
            resultado,
            comentario
        )
        VALUES (
            gen_random_uuid(),
            7002,
            'Validar evento',
            'Sin ticket',
            'Prueba de respaldo insuficiente'
        );

        RAISE EXCEPTION
            'Se permitió registrar un evento sin respaldo.';

    EXCEPTION
        WHEN insufficient_privilege THEN
            NULL;
    END;

    -- Prueba 6: impedir que el Analista cierre gestiones.

    UPDATE public.gestion
    SET estado = 'Cerrada'
    WHERE folio = folio_prueba;

    GET DIAGNOSTICS filas = ROW_COUNT;

    IF filas <> 0 THEN
        RAISE EXCEPTION
            'El Analista pudo cerrar una gestión.';
    END IF;

END;
$$;

-- Revertir todos los registros temporales.

ROLLBACK;

SELECT
    '6 de 6 pruebas SQL del Analista aprobadas'
    AS resultado;
