BEGIN;

CREATE TABLE pagos (
  id_pago UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  id_pedido UUID NOT NULL,
  monto NUMERIC(10,2) NOT NULL,
  estado estado_pago NOT NULL,
  referencia VARCHAR(100),
  fecha_pago TIMESTAMP DEFAULT now(),

  CONSTRAINT fk_pagos_pedido
    FOREIGN KEY (id_pedido)
    REFERENCES pedidos(id_pedido)
    ON DELETE CASCADE
);

COMMIT;
