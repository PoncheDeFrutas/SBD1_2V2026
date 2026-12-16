-- SBD1
-- Joins 07 | CROSS JOIN y producto cartesiano

-- Tres productos para el ejemplo de las diapositivas
SELECT id_producto, nombre
FROM producto
WHERE id_producto IN ('PRO01', 'PRO02', 'PRO03')
ORDER BY id_producto;

SELECT * FROM color_demo ORDER BY color;


-- Generar todas las combinaciones de los 3 productos con los 2 colores.
-- Resultado esperado: 3 x 2 = 6 filas.
SELECT p.nombre AS producto, c.color
FROM producto p
CROSS JOIN color_demo c
WHERE p.id_producto IN ('PRO01', 'PRO02', 'PRO03')
ORDER BY p.id_producto, c.color;


-- Si no se limita el catálogo: 6 x 2 = 12 filas.
SELECT p.nombre AS producto, c.color
FROM producto p
CROSS JOIN color_demo c
ORDER BY p.id_producto, c.color;


-- Listar dos tablas sin condición crea un producto cartesiano.
-- Resultado esperado: 6 x 3 = 18 filas (incluye parejas incorrectas).
SELECT p.nombre AS producto, c.nombre AS categoria
FROM producto p, categoria c
ORDER BY p.id_producto, c.id_categoria;

-- Solución: incorporar la condición entre FK y PK.
-- Resultado esperado: 6 filas; una categoría válida por producto.
SELECT p.nombre AS producto, c.nombre AS categoria
FROM producto p
JOIN categoria c
    ON p.categoria_id_categoria = c.id_categoria
ORDER BY p.id_producto;
