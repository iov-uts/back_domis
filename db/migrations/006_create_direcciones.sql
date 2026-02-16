BEGIN;

CREATE TABLE IF NOT EXISTS direcciones (
  id_direccion UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  id_cliente UUID NOT NULL,
  direccion TEXT NOT NULL,
  referencia TEXT,
  lat DECIMAL(9,6),
  lng DECIMAL(9,6),
  fecha_creacion TIMESTAMP DEFAULT now(),

  CONSTRAINT fk_direcciones_cliente
    FOREIGN KEY (id_cliente)
    REFERENCES clientes(id_cliente)
    ON DELETE CASCADE
);

COMMIT;
