-- SBD1
-- Transacciones 02 | Datos iniciales de inventario
-- Requisito: datos de examples/09_joins/01_initial_data.sql.
-- Ejecutar una sola vez.

INSERT INTO inventario (id_producto, stock) VALUES ('PRO01', 10);
INSERT INTO inventario (id_producto, stock) VALUES ('PRO02', 15);
INSERT INTO inventario (id_producto, stock) VALUES ('PRO03', 5);
INSERT INTO inventario (id_producto, stock) VALUES ('PRO04', 20);
INSERT INTO inventario (id_producto, stock) VALUES ('PRO05', 8);
INSERT INTO inventario (id_producto, stock) VALUES ('PRO06', 4);

COMMIT;

-- Comprobar las existencias de cada producto.
SELECT p.nombre, i.stock FROM producto p
JOIN inventario i ON p.id_producto = i.id_producto
ORDER BY p.id_producto;

-- La línea PED02-PRO01 aún no debe existir.
SELECT * FROM detalle_pedido
WHERE pedido_id_pedido = 'PED02' AND producto_id_producto = 'PRO01';
