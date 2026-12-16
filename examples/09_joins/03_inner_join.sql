-- SBD1
-- Joins 03 | INNER JOIN y alias de tabla

-- Identificar dónde vive cada dato
SELECT id_producto, nombre, categoria_id_categoria
FROM producto;

SELECT id_categoria, nombre
FROM categoria;


-- Mostrar el nombre del producto y el de su categoría
-- Resultado esperado: 6 filas, una por producto.
SELECT producto.nombre, categoria.nombre
FROM producto
JOIN categoria
    ON producto.categoria_id_categoria = categoria.id_categoria
ORDER BY producto.id_producto;


-- Utilizar alias de tabla y alias de columna
-- En Oracle, el alias de tabla se escribe sin AS.
SELECT p.nombre AS producto, c.nombre AS categoria
FROM producto p
INNER JOIN categoria c
    ON p.categoria_id_categoria = c.id_categoria
ORDER BY p.id_producto;


-- INNER JOIN: conserva solo las parejas coincidentes
-- Resultado esperado: Luis (2) y María (3).
SELECT i.id_persona AS id_inscrito, a.id_persona AS id_asistencia,
       i.nombre, a.hora
FROM inscritos i
INNER JOIN asistencia a
    ON i.id_persona = a.id_persona
ORDER BY i.id_persona;


-- Una categoría se repite cuando tiene varios productos
-- Resultado esperado: 6 filas, 2 productos por categoría.
SELECT c.id_categoria, c.nombre AS categoria,
       p.id_producto, p.nombre AS producto
FROM categoria c
JOIN producto p
    ON c.id_categoria = p.categoria_id_categoria
ORDER BY c.id_categoria, p.id_producto;
