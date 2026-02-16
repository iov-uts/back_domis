BEGIN;

CREATE TABLE motorizados (
  id_motorizado UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  id_usuario UUID NOT NULL,
  placa VARCHAR(20),
  licencia VARCHAR(50),
  disponible BOOLEAN NOT NULL DEFAULT true,

  CONSTRAINT fk_motorizados_usuario
    FOREIGN KEY (id_usuario)
    REFERENCES usuarios(id_usuario)
);

COMMIT;
    