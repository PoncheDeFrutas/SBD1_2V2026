-- SBD1
-- Agregaciones | GROUP BY

-- 1. Mostrar el pedido de cada detalle.
SELECT pedido_id_pedido, cantidad FROM detalle_pedido;

-- 2. Contar todas las líneas.
SELECT COUNT(*) FROM detalle_pedido;

-- 3. Contar líneas por pedido.
SELECT pedido_id_pedido, COUNT(*)
FROM detalle_pedido
GROUP BY pedido_id_pedido;

-- 4. Sumar unidades por pedido.
SELECT pedido_id_pedido, SUM(cantidad)
FROM detalle_pedido
GROUP BY pedido_id_pedido;

-- 5. Combinar ambas medidas.
SELECT pedido_id_pedido, COUNT(*) AS lineas, SUM(cantidad) AS unidades
FROM detalle_pedido
GROUP BY pedido_id_pedido;

-- 6. Agrupar por producto en lugar de pedido.
SELECT producto_id_producto, SUM(cantidad)
FROM detalle_pedido
GROUP BY producto_id_producto;

-- 7. Contar pedidos por cliente.
SELECT cliente_id_cliente, COUNT(*)
FROM pedido
GROUP BY cliente_id_cliente;

-- 8. Agrupar por cliente y fecha.
SELECT cliente_id_cliente, fecha, COUNT(*)
FROM pedido
GROUP BY cliente_id_cliente, fecha;

-- 9. Error: falta una columna en GROUP BY (ORA-00979).
-- SELECT pedido_id_pedido, producto_id_producto, COUNT(*) FROM detalle_pedido GROUP BY pedido_id_pedido;

-- Corrección: una fila por pedido y producto.
SELECT pedido_id_pedido, producto_id_producto, COUNT(*)
FROM detalle_pedido
GROUP BY pedido_id_pedido, producto_id_producto;
