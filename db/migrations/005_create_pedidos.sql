BEGIN;

CREATE TABLE pedidos (
  id_pedido UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  id_cliente UUID NOT NULL,
  id_motorizado UUID,
  descripcion TEXT,
  direccion_entrega TEXT NOT NULL,
  estado estado_pedido NOT NULL DEFAULT 'creado',
  monto_total NUMERIC(10,2) NOT NULL,
  fecha_creacion TIMESTAMP NOT NULL DEFAULT now(),

  CONSTRAINT fk_pedidos_cliente
    FOREIGN KEY (id_cliente)
    REFERENCES clientes(id_cliente),

  CONSTRAINT fk_pedidos_motorizado
    FOREIGN KEY (id_motorizado)
    REFERENCES motorizados(id_motorizado)
);

CREATE INDEX idx_pedidos_estado ON pedidos(estado);

COMMIT;
