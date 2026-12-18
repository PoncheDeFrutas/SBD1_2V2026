-- SBD1
-- Agregaciones | Agregaciones con JOIN

-- 1. Mostrar los pedidos y sus clientes.
SELECT p.id_pedido, c.nombre
FROM pedido p
JOIN cliente c
    ON p.cliente_id_cliente = c.id_cliente;

-- 2. Contar pedidos por cliente.
SELECT c.nombre, COUNT(*)
FROM pedido p JOIN cliente c ON p.cliente_id_cliente = c.id_cliente
GROUP BY c.nombre;

-- 3. Conservar también clientes sin pedidos.
SELECT c.nombre, p.id_pedido
FROM cliente c
LEFT JOIN pedido p
    ON p.cliente_id_cliente = c.id_cliente;

-- 4. COUNT(*) cuenta incluso la fila sin pedido.
SELECT c.nombre, COUNT(*)
FROM cliente c
LEFT JOIN pedido p
    ON p.cliente_id_cliente = c.id_cliente
GROUP BY c.nombre;

-- 5. COUNT(columna) omite NULL. Sofía tiene 0 pedidos.
SELECT c.nombre, COUNT(p.id_pedido)
FROM cliente c
LEFT JOIN pedido p
    ON p.cliente_id_cliente = c.id_cliente
GROUP BY c.nombre;

-- 6. Mostrar los detalles de PED11. Dos líneas.
SELECT * FROM detalle_pedido WHERE pedido_id_pedido = 'PED11';

-- 7. Importe correcto: Q600.
SELECT SUM(cantidad * precio_venta)
FROM detalle_pedido WHERE pedido_id_pedido = 'PED11';

-- 8. Agregar los teléfonos: ahora hay cuatro filas.
SELECT d.producto_id_producto, t.telefono, d.cantidad * d.precio_venta AS importe
FROM detalle_pedido d
JOIN pedido p ON d.pedido_id_pedido = p.id_pedido
JOIN cliente_telefono t ON p.cliente_id_cliente = t.cliente_id_cliente
WHERE p.id_pedido = 'PED11';

-- 9. La suma se duplica: Q1200 (incorrecto para el importe del pedido).
SELECT SUM(d.cantidad * d.precio_venta)
FROM detalle_pedido d
JOIN pedido p ON d.pedido_id_pedido = p.id_pedido
JOIN cliente_telefono t ON p.cliente_id_cliente = t.cliente_id_cliente
WHERE p.id_pedido = 'PED11';

-- Para obtener el importe correcto, utilizar la consulta 7.
