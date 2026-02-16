BEGIN;

-- Roles de usuario
CREATE TYPE rol_usuario AS ENUM (
  'admin',
  'operador',
  'motorizado'
);

-- Estado general (activo / inactivo)
CREATE TYPE estado_general AS ENUM (
  'activo',
  'inactivo'
);

-- Estado del pedido
CREATE TYPE estado_pedido AS ENUM (
  'creado',
  'asignado',
  'en_camino',
  'entregado',
  'cancelado'
);

-- Estado del pago
CREATE TYPE estado_pago AS ENUM (
  'pendiente',
  'pagado',
  'rechazado'
);

-- Estado del cierre
CREATE TYPE estado_cierre AS ENUM (
  'abierto',
  'cerrado',
  'pagado'
);

COMMIT;
