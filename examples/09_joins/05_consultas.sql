-- SBD1
-- Joins | Consultas multitabla de TechStore


-- 1. Mostrar cada pedido con el nombre de su cliente.
-- Resultado: 6 filas, una por pedido.
SELECT pe.id_pedido, c.nombre AS cliente
FROM pedido pe
JOIN cliente c
    ON pe.cliente_id_cliente = c.id_cliente
ORDER BY pe.id_pedido;


-- 2. Incorporar las líneas del pedido.
-- Resultado: 12 filas, una por línea de detalle.
SELECT pe.id_pedido, c.nombre AS cliente,
       d.producto_id_producto, d.cantidad
FROM pedido pe
JOIN cliente c
    ON pe.cliente_id_cliente = c.id_cliente
JOIN detalle_pedido d
    ON d.pedido_id_pedido = pe.id_pedido
ORDER BY pe.id_pedido, d.producto_id_producto;


-- 3. Incorporar el nombre del producto.
-- Resultado: 12 filas; cada línea encuentra un producto.
SELECT pe.id_pedido, c.nombre AS cliente,
       p.nombre AS producto, d.cantidad
FROM pedido pe
JOIN cliente c
    ON pe.cliente_id_cliente = c.id_cliente
JOIN detalle_pedido d
    ON d.pedido_id_pedido = pe.id_pedido
JOIN producto p
    ON d.producto_id_producto = p.id_producto
ORDER BY pe.id_pedido, p.id_producto;


-- 4. Filtrar las líneas de dos unidades o más.
-- Resultado: 4 filas.
SELECT pe.id_pedido, c.nombre AS cliente,
       p.nombre AS producto, d.cantidad
FROM pedido pe
JOIN cliente c
    ON pe.cliente_id_cliente = c.id_cliente
JOIN detalle_pedido d
    ON d.pedido_id_pedido = pe.id_pedido
JOIN producto p
    ON d.producto_id_producto = p.id_producto
WHERE d.cantidad >= 2
ORDER BY pe.id_pedido, p.id_producto;


-- 5. Filtro en ON: conservar todas las categorías y buscar monitores.
-- Resultado: 4 filas. Periféricos y Almacenamiento aparecen con NULL.
SELECT c.nombre AS categoria, p.nombre AS producto
FROM categoria c
LEFT JOIN producto p
    ON c.id_categoria = p.categoria_id_categoria
    AND p.nombre LIKE 'Monitor%'
ORDER BY c.id_categoria, p.id_producto;


-- 6. Filtro en WHERE: conservar solo las filas que cumplen el filtro.
-- Resultado: 2 filas. Solo aparecen los monitores.
SELECT c.nombre AS categoria, p.nombre AS producto
FROM categoria c
LEFT JOIN producto p
    ON c.id_categoria = p.categoria_id_categoria
WHERE p.nombre LIKE 'Monitor%'
ORDER BY c.id_categoria, p.id_producto;
