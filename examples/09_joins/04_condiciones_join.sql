-- SBD1
-- Joins | ON, USING, NATURAL JOIN y CROSS JOIN


-- 1. ON: comparar las columnas de relación explícitamente.
-- PRO02 y PRO03 coinciden por código, aunque PRO03 tiene otro nombre.
SELECT p.id_producto, p.nombre AS catalogo, i.nombre AS inventario
FROM producto p
JOIN inventario_demo i
    ON p.id_producto = i.id_producto
ORDER BY p.id_producto;


-- USING: ambas tablas tienen una columna llamada id_producto.
-- Resultado: las mismas 2 filas. La columna común se escribe sin alias.
SELECT id_producto, p.nombre AS catalogo, i.nombre AS inventario
FROM producto p
JOIN inventario_demo i
    USING (id_producto)
ORDER BY id_producto;


-- USING también se puede combinar con LEFT JOIN.
-- Resultado: 6 productos.
SELECT id_producto, p.nombre AS producto, i.existencia
FROM producto p
LEFT JOIN inventario_demo i
    USING (id_producto)
ORDER BY id_producto;


-- NATURAL JOIN: compara automáticamente id_producto Y nombre.
-- Resultado: solo PRO02; PRO03 tiene un nombre diferente en inventario.
SELECT id_producto, nombre, existencia
FROM producto
NATURAL JOIN inventario_demo
ORDER BY id_producto;


-- 2. ON con una clave compuesta.
-- Se busca la línea PED01 / PRO02; comparar solo el pedido no es suficiente.
-- Resultado: 2 filas (PED01 / PRO01 y PED01 / PRO02).
SELECT d.pedido_id_pedido, d.producto_id_producto
FROM linea_revision_demo r
JOIN detalle_pedido d
    ON d.pedido_id_pedido = r.id_pedido
ORDER BY d.producto_id_producto;


-- Agregar la segunda columna de la clave.
-- Resultado: solo PED01 / PRO02.
SELECT d.pedido_id_pedido, d.producto_id_producto
FROM linea_revision_demo r
JOIN detalle_pedido d
    ON d.pedido_id_pedido = r.id_pedido
    AND d.producto_id_producto = r.id_producto;


-- 3. Unión no igualitaria: clasificar el precio de venta por rango.
-- Resultado: 12 filas, una por línea de pedido.
SELECT d.precio_venta, r.clasificacion
FROM detalle_pedido d
JOIN rango_precio_demo r
    ON d.precio_venta >= r.minimo
    AND (d.precio_venta < r.maximo OR r.maximo IS NULL)
ORDER BY d.precio_venta;


-- 4. CROSS JOIN: generar combinaciones potenciales cliente-categoría.
-- No representa compras reales. Resultado: 4 clientes x 3 categorías = 12.
SELECT c.nombre AS cliente, ca.nombre AS categoria
FROM cliente c
CROSS JOIN categoria ca
ORDER BY c.id_cliente, ca.id_categoria;


-- ¿Qué sucede si olvidamos relacionar producto con categoría?
-- Resultado incorrecto para el catálogo: 6 x 3 = 18 filas.
SELECT p.nombre AS producto, c.nombre AS categoria
FROM producto p, categoria c
ORDER BY p.id_producto, c.id_categoria;


-- Con la condición de relación recuperamos el catálogo correcto.
-- Resultado: 6 filas.
SELECT p.nombre AS producto, c.nombre AS categoria
FROM producto p
JOIN categoria c
    ON p.categoria_id_categoria = c.id_categoria
ORDER BY p.id_producto;
