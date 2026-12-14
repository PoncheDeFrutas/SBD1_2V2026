-- SBD1
-- DQL 02 | Filtrar registros

-- Operadores de comparación
SELECT * FROM detalle_pedido WHERE cantidad = 2;
SELECT * FROM detalle_pedido WHERE cantidad > 2;
SELECT * FROM detalle_pedido WHERE cantidad >= 2;
SELECT * FROM detalle_pedido WHERE cantidad < 2;
SELECT * FROM detalle_pedido WHERE cantidad <= 2;
SELECT * FROM detalle_pedido WHERE cantidad <> 2;


-- Operadores lógicos

-- AND: detalles del pedido PED01 con dos o más unidades
SELECT pedido_id_pedido, producto_id_producto, cantidad
FROM detalle_pedido
WHERE pedido_id_pedido = 'PED01'
    AND cantidad >= 2;

-- OR: detalles de PED01 o con dos o más unidades
SELECT pedido_id_pedido, producto_id_producto, cantidad
FROM detalle_pedido
WHERE pedido_id_pedido = 'PED01'
    OR cantidad >= 2;

-- NOT: detalles con menos de dos unidades
SELECT * FROM detalle_pedido WHERE NOT (cantidad >= 2);


-- Combinar condiciones utilizando paréntesis
SELECT * FROM detalle_pedido
WHERE pedido_id_pedido = 'PED01'
    AND (cantidad = 1 OR cantidad = 2);

-- ¿Qué sucede si quitamos los paréntesis?
SELECT * FROM detalle_pedido
WHERE pedido_id_pedido = 'PED01'
    AND cantidad = 1 OR cantidad = 2;


-- BETWEEN: precios entre Q100 y Q150 (incluye los extremos)
SELECT pedido_id_pedido, producto_id_producto, precio_venta
FROM detalle_pedido
WHERE precio_venta BETWEEN 100 AND 150;

-- Obtener el mismo resultado con operadores de comparación
SELECT pedido_id_pedido, producto_id_producto, precio_venta
FROM detalle_pedido
WHERE precio_venta >= 100 AND precio_venta <= 150;


-- IN: buscar productos a partir de una lista
SELECT * FROM producto WHERE id_producto IN ('PRO01', 'PRO03');

-- Obtener el mismo resultado utilizando OR
SELECT * FROM producto WHERE id_producto = 'PRO01' OR id_producto = 'PRO03';
