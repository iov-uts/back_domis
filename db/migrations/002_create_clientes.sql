BEGIN;

CREATE TABLE IF NOT EXISTS clientes (
  id_cliente UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nombre VARCHAR(150) NOT NULL,
  telefono VARCHAR(20),
  tipo VARCHAR(20) NOT NULL, -- negocio / persona
  estado estado_general NOT NULL DEFAULT 'activo',
  fecha_creacion TIMESTAMP NOT NULL DEFAULT now()
);

COMMIT;

