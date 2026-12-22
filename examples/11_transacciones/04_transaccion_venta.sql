-- SBD1
-- Transacciones 04 | Venta en dos tablas
-- Sin triggers activos. Autocommit desactivado.

-- 1. Estado inicial: 10 unidades y ninguna línea PED02-PRO01.
SELECT * FROM inventario WHERE id_producto = 'PRO01';
SELECT * FROM detalle_pedido WHERE pedido_id_pedido = 'PED02';

-- 2. Registrar la venta y descontar existencias.
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (3, 350, 'PED02', 'PRO01');

UPDATE inventario SET stock = stock - 3 WHERE id_producto = 'PRO01';

-- Ambas operaciones están pendientes.
SELECT * FROM detalle_pedido WHERE pedido_id_pedido = 'PED02';
SELECT * FROM inventario WHERE id_producto = 'PRO01';

COMMIT;
-- Resultado: detalle registrado y stock 7.

-- 3. Restablecer el estado de práctica.
DELETE FROM detalle_pedido
WHERE pedido_id_pedido = 'PED02' AND producto_id_producto = 'PRO01';

UPDATE inventario SET stock = 10 WHERE id_producto = 'PRO01';
COMMIT;

-- 4. Repetir el INSERT, pero simular un descuento incorrecto.
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (3, 350, 'PED02', 'PRO01');

-- Error esperado: ORA-02290, el stock no puede quedar en -2.
-- Ejecutar la siguiente instrucción por separado, descomentándola.
-- UPDATE inventario SET stock = stock - 12 WHERE id_producto = 'PRO01';

-- Oracle revierte la sentencia fallida, no toda la transacción.
SELECT * FROM detalle_pedido WHERE pedido_id_pedido = 'PED02';

-- Revertir también el INSERT pendiente.
ROLLBACK;
SELECT * FROM detalle_pedido WHERE pedido_id_pedido = 'PED02';
SELECT * FROM inventario WHERE id_producto = 'PRO01';
-- Resultado: sin PED02-PRO01 y stock 10.
