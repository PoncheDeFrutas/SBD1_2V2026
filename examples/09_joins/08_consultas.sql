-- SBD1
-- Joins 08 | Consultas multitabla y validación

-- Mostrar el nombre de cada producto y su categoría.
-- Una fila por producto. Resultado esperado: 6 filas.
SELECT p.nombre AS producto, c.nombre AS categoria
FROM producto p
JOIN categoria c
    ON p.categoria_id_categoria = c.id_categoria
ORDER BY p.id_producto;


-- Mostrar cada pedido con el nombre de su cliente.
-- Una fila por pedido. Resultado esperado: 6 filas.
SELECT pe.id_pedido, c.nombre AS cliente
FROM cliente c
JOIN pedido pe
    ON pe.cliente_id_cliente = c.id_cliente
ORDER BY pe.id_pedido;


-- Incorporar las líneas del detalle de cada pedido.
-- Una fila por línea (pedido y producto). Resultado esperado: 12 filas.
SELECT pe.id_pedido, c.nombre AS cliente,
       d.producto_id_producto, d.cantidad
FROM cliente c
JOIN pedido pe
    ON pe.cliente_id_cliente = c.id_cliente
JOIN detalle_pedido d
    ON d.pedido_id_pedido = pe.id_pedido
ORDER BY pe.id_pedido, d.producto_id_producto;


-- Incorporar el nombre del producto.
-- Resultado esperado: sigue habiendo 12 filas.
SELECT pe.id_pedido, c.nombre AS cliente,
       p.nombre AS producto, d.cantidad
FROM cliente c
JOIN pedido pe
    ON pe.cliente_id_cliente = c.id_cliente
JOIN detalle_pedido d
    ON d.pedido_id_pedido = pe.id_pedido
JOIN producto p
    ON d.producto_id_producto = p.id_producto
ORDER BY pe.id_pedido, p.id_producto;


-- Filtrar las líneas con al menos dos unidades y ordenar por cliente.
-- Resultado esperado: 4 filas.
-- PED01 / Mouse inalámbrico / 2
-- PED05 / Memoria USB 64 GB / 2
-- PED04 / SSD 1 TB / 2
-- PED02 / Memoria USB 64 GB / 3
SELECT pe.id_pedido, c.nombre AS cliente,
       p.nombre AS producto, d.cantidad
FROM cliente c
JOIN pedido pe
    ON pe.cliente_id_cliente = c.id_cliente
JOIN detalle_pedido d
    ON d.pedido_id_pedido = pe.id_pedido
JOIN producto p
    ON d.producto_id_producto = p.id_producto
WHERE d.cantidad >= 2
ORDER BY cliente, pe.id_pedido, p.id_producto;


-- Buscar monitores conservando todas las categorías.
-- ON determina qué productos pueden formar pareja.
-- Resultado esperado: 4 filas; CAT01 y CAT02 con producto NULL,
-- CAT03 con dos productos.
SELECT c.nombre AS categoria, p.nombre AS producto
FROM categoria c
LEFT JOIN producto p
    ON c.id_categoria = p.categoria_id_categoria
    AND p.nombre LIKE 'Monitor%'
ORDER BY c.id_categoria, p.id_producto;


-- Comparar: el filtro en WHERE se aplica al resultado de la unión.
-- Resultado esperado: únicamente los 2 monitores.
SELECT c.nombre AS categoria, p.nombre AS producto
FROM categoria c
LEFT JOIN producto p
    ON c.id_categoria = p.categoria_id_categoria
WHERE p.nombre LIKE 'Monitor%'
ORDER BY c.id_categoria, p.id_producto;


-- Validar el recorrido entre tablas con una línea conocida.
-- Resultado esperado: PED01 / Ana López / PRO02 / Mouse inalámbrico / 2.
SELECT pe.id_pedido, c.nombre AS cliente,
       p.id_producto, p.nombre AS producto, d.cantidad
FROM cliente c
JOIN pedido pe
    ON pe.cliente_id_cliente = c.id_cliente
JOIN detalle_pedido d
    ON d.pedido_id_pedido = pe.id_pedido
JOIN producto p
    ON d.producto_id_producto = p.id_producto
WHERE pe.id_pedido = 'PED01' AND p.id_producto = 'PRO02';
