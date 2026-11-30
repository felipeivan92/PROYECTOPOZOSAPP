SELECT
    g.folio,
    g.id_evento,
    g.accion,
    g.resultado,
    g.comentario,
    g.estado,
    g.motivo_anulacion,
    g.fecha_hora,
    creador.rol AS rol_creador,
    g.fecha_actualizacion,
    actualizador.rol AS rol_actualizador,
    g.fecha_actualizacion >= g.fecha_hora
        AS auditoria_coherente
FROM public.gestion g
LEFT JOIN public.perfil creador
    ON creador.id_usuario = g.id_usuario
LEFT JOIN public.perfil actualizador
    ON actualizador.id_usuario = g.actualizado_por
WHERE g.folio =
    '8f755943-e9a5-4503-b387-b3f57df4ef9b';
