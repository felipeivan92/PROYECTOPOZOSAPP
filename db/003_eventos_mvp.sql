-- Aqua Trace · Avance 9 · incremento no destructivo sobre la base del Avance 8.
-- REVISAR en la consola SQL de Supabase del entorno de EVALUACION antes de aplicar.
-- No recrea tablas, usuarios, gestiones, políticas RLS ni altera perfiles.
-- Datos 100 % ficticios. Reejecutable sin duplicar eventos.
BEGIN;

ALTER TABLE public.evento
  ADD COLUMN IF NOT EXISTS codigo_obra TEXT,
  ADD COLUMN IF NOT EXISTS fecha_evento TIMESTAMPTZ,
  ADD COLUMN IF NOT EXISTS valor_medido NUMERIC(12, 3),
  ADD COLUMN IF NOT EXISTS limite NUMERIC(12, 3),
  ADD COLUMN IF NOT EXISTS valor_dga NUMERIC(12, 3),
  ADD COLUMN IF NOT EXISTS valor_licor NUMERIC(12, 3),
  ADD COLUMN IF NOT EXISTS unidad_medida TEXT,
  ADD COLUMN IF NOT EXISTS prioridad TEXT;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint
    WHERE conrelid = 'public.evento'::regclass
      AND conname = 'evento_prioridad_valida'
  ) THEN
    ALTER TABLE public.evento ADD CONSTRAINT evento_prioridad_valida
      CHECK (prioridad IN ('Alta', 'Media', 'Baja'));
  END IF;
END $$;

-- Se completan únicamente los campos nuevos faltantes de los eventos históricos.
-- Se preservan sus id_evento, evidencia, respaldo y gestiones ya existentes.
UPDATE public.evento
SET codigo_obra = COALESCE(codigo_obra, 'OBRA-DEMO-01'),
    fecha_evento = COALESCE(fecha_evento, '2026-11-20T09:00:00Z'::timestamptz),
    valor_medido = COALESCE(valor_medido, 0.720),
    limite = COALESCE(limite, 0.600),
    valor_dga = COALESCE(valor_dga, 0.720),
    valor_licor = COALESCE(valor_licor, 0.730),
    unidad_medida = COALESCE(unidad_medida, 'L/s'),
    prioridad = COALESCE(prioridad, 'Alta')
WHERE id_evento = 7001 AND codigo_pozo = 'DEMO-01';

UPDATE public.evento
SET codigo_obra = COALESCE(codigo_obra, 'OBRA-DEMO-02'),
    fecha_evento = COALESCE(fecha_evento, '2026-11-20T10:00:00Z'::timestamptz),
    unidad_medida = COALESCE(unidad_medida, 'L/s'),
    prioridad = COALESCE(prioridad, 'Alta')
WHERE id_evento = 7002 AND codigo_pozo = 'DEMO-02';

-- Eventos adicionales para rutas de usuario, umbral exacto y respaldo parcial.
INSERT INTO public.evento
(id_evento,codigo_pozo,tipo_anomalia,evidencia,respaldo_suficiente,
 codigo_obra,fecha_evento,valor_medido,limite,valor_dga,valor_licor,
 unidad_medida,prioridad)
VALUES
(7003,'DEMO-03','Umbral en revisión',
 'El valor coincide con el límite ficticio; requiere revisión del criterio.',TRUE,
 'OBRA-DEMO-03','2026-11-21T08:30:00Z',0.600,0.600,0.600,0.600,'L/s','Media'),
(7004,'DEMO-04','Lectura duplicada',
 'Dos lecturas idénticas en un intervalo ficticio; respaldo completo.',TRUE,
 'OBRA-DEMO-04','2026-11-21T11:00:00Z',0.350,0.600,0.350,0.350,'L/s','Baja'),
(7005,'DEMO-05','Dato faltante',
 'Falta el contraste DGA; el respaldo es parcial y no permite gestionar.',FALSE,
 'OBRA-DEMO-05','2026-11-22T08:00:00Z',0.540,0.600,NULL,0.540,'L/s','Media')
ON CONFLICT (id_evento) DO NOTHING;

-- No habilitar gestiones con respaldo declarado pero incompleto.
ALTER TABLE public.evento DROP CONSTRAINT IF EXISTS evento_respaldo_completo_mvp;
ALTER TABLE public.evento ADD CONSTRAINT evento_respaldo_completo_mvp CHECK (
  NOT respaldo_suficiente OR (
    NULLIF(btrim(evidencia), '') IS NOT NULL AND NULLIF(btrim(codigo_obra), '') IS NOT NULL
    AND fecha_evento IS NOT NULL AND valor_medido IS NOT NULL AND limite IS NOT NULL
    AND valor_dga IS NOT NULL AND valor_licor IS NOT NULL AND NULLIF(btrim(tipo_anomalia), '') IS NOT NULL
  )
);

-- No se concede ningún privilegio nuevo. Se conservan RLS y los permisos
-- de SELECT para los perfiles operativos definidos en el Avance 8.
COMMIT;

-- Comprobación opcional (solo lectura) después del COMMIT:
-- SELECT id_evento, prioridad, codigo_obra, fecha_evento, respaldo_suficiente
-- FROM public.evento WHERE id_evento BETWEEN 7001 AND 7005 ORDER BY id_evento;
