BEGIN;

CREATE TABLE cierres_motorizados (
  id_cierre UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  id_motorizado UUID NOT NULL,
  fecha DATE NOT NULL,
  total_pedidos INT NOT NULL,
  total_bruto NUMERIC(10,2) NOT NULL,
  total_comision NUMERIC(10,2) NOT NULL,
  total_neto NUMERIC(10,2) NOT NULL,
  estado estado_cierre NOT NULL DEFAULT 'abierto',
  fecha_creacion TIMESTAMP NOT NULL DEFAULT now(),

  CONSTRAINT fk_cierres_motorizado
    FOREIGN KEY (id_motorizado)
    REFERENCES motorizados(id_motorizado),

  CONSTRAINT unique_cierre_diario
    UNIQUE (id_motorizado, fecha)
);

COMMIT;
