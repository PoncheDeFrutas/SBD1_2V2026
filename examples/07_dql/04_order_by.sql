-- SBD1
-- DQL 04 | Ordenar resultados

-- Consultar productos sin solicitar un orden específico
SELECT id_producto, nombre FROM producto;

-- Orden alfabético ascendente
SELECT id_producto, nombre FROM producto ORDER BY nombre ASC;

-- Orden alfabético descendente
SELECT id_producto, nombre FROM producto ORDER BY nombre DESC;


-- Ordenar los detalles por cantidad
SELECT pedido_id_pedido, producto_id_producto, cantidad
FROM detalle_pedido
ORDER BY cantidad DESC;

-- Resolver empates utilizando el identificador del pedido y producto
SELECT pedido_id_pedido, producto_id_producto, cantidad
FROM detalle_pedido
ORDER BY cantidad DESC, pedido_id_pedido ASC, producto_id_producto ASC;


-- Ordenar utilizando el alias de una columna
SELECT id_producto AS codigo, nombre AS producto
FROM producto
ORDER BY producto ASC;

-- Consultar los pedidos desde el más reciente
SELECT id_pedido, fecha, cliente_id_cliente
FROM pedido
ORDER BY fecha DESC, id_pedido ASC;
