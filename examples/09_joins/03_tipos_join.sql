-- SBD1
-- Joins | INNER, LEFT, RIGHT, FULL y filas sin pareja


-- 1. Productos con el nombre de su categoría.
-- JOIN e INNER JOIN son equivalentes.
-- Resultado: 6 productos.
SELECT producto.nombre, categoria.nombre
FROM producto
JOIN categoria
    ON producto.categoria_id_categoria = categoria.id_categoria;


-- La misma consulta utilizando alias.
SELECT p.nombre AS producto, c.nombre AS categoria
FROM producto p
INNER JOIN categoria c
    ON p.categoria_id_categoria = c.id_categoria
ORDER BY p.id_producto;


-- 2. Comparar catálogo e inventario.
-- PRODUCTO: PRO01, PRO02, PRO03, PRO04, PRO05 y PRO06.
-- INVENTARIO_DEMO: PRO02, PRO03 y PRO07.
SELECT id_producto, nombre FROM producto ORDER BY id_producto;
SELECT * FROM inventario_demo ORDER BY id_producto;


-- INNER JOIN: solo productos con registro de inventario.
-- Resultado: 2 filas (PRO02 y PRO03).
SELECT p.id_producto AS catalogo, i.id_producto AS inventario, i.existencia
FROM producto p
INNER JOIN inventario_demo i
    ON p.id_producto = i.id_producto
ORDER BY p.id_producto;


-- LEFT JOIN: conservar todos los productos del catálogo.
-- Resultado: 6 filas. PRO01, PRO04, PRO05 y PRO06 no tienen pareja.
-- PRO02 sí tiene registro, aunque su existencia sea NULL.
SELECT p.id_producto AS catalogo, i.id_producto AS inventario, i.existencia
FROM producto p
LEFT JOIN inventario_demo i
    ON p.id_producto = i.id_producto
ORDER BY p.id_producto;


-- RIGHT JOIN: conservar todos los registros del inventario.
-- Resultado: 3 filas. PRO07 no está en el catálogo.
SELECT p.id_producto AS catalogo, i.id_producto AS inventario, i.existencia
FROM producto p
RIGHT JOIN inventario_demo i
    ON p.id_producto = i.id_producto
ORDER BY i.id_producto;


-- Invertir las tablas y utilizar LEFT JOIN da el mismo resultado.
SELECT p.id_producto AS catalogo, i.id_producto AS inventario, i.existencia
FROM inventario_demo i
LEFT JOIN producto p
    ON p.id_producto = i.id_producto
ORDER BY i.id_producto;


-- FULL OUTER JOIN: conservar ambas listas.
-- Resultado: 7 filas (2 parejas y 5 registros sin pareja).
SELECT p.id_producto AS catalogo, i.id_producto AS inventario, i.existencia
FROM producto p
FULL OUTER JOIN inventario_demo i
    ON p.id_producto = i.id_producto
ORDER BY p.id_producto, i.id_producto;


-- 3. Productos sin registro de inventario.
-- Comprobar la PK del lado derecho, no la existencia.
-- Resultado: PRO01, PRO04, PRO05 y PRO06.
SELECT p.id_producto, p.nombre
FROM producto p
LEFT JOIN inventario_demo i
    ON p.id_producto = i.id_producto
WHERE i.id_producto IS NULL
ORDER BY p.id_producto;


-- Registros de inventario sin producto en el catálogo.
-- Resultado: PRO07.
SELECT i.id_producto, i.nombre
FROM producto p
RIGHT JOIN inventario_demo i
    ON p.id_producto = i.id_producto
WHERE p.id_producto IS NULL;


-- Registros que aparecen en una sola lista.
-- Resultado: 5 filas.
SELECT p.id_producto AS catalogo, i.id_producto AS inventario
FROM producto p
FULL OUTER JOIN inventario_demo i
    ON p.id_producto = i.id_producto
WHERE p.id_producto IS NULL OR i.id_producto IS NULL
ORDER BY p.id_producto, i.id_producto;
