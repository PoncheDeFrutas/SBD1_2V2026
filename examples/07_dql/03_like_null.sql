-- SBD1
-- DQL 03 | Patrones y valores NULL

-- LIKE: productos cuyo nombre comienza con Monitor
SELECT id_producto, nombre FROM producto WHERE nombre LIKE 'Monitor%';

-- Productos cuyo nombre termina en GB
SELECT id_producto, nombre FROM producto WHERE nombre LIKE '%GB';

-- Productos cuyo nombre contiene la letra o
SELECT id_producto, nombre FROM producto WHERE nombre LIKE '%o%';

-- _ representa exactamente un carácter
SELECT id_producto, nombre FROM producto WHERE nombre LIKE 'Monitor 2_ pulgadas';

-- NOT LIKE: productos que no comienzan con Monitor
SELECT id_producto, nombre FROM producto WHERE nombre NOT LIKE 'Monitor%';


-- Buscar productos sin nombre
-- Resultado esperado: 0 filas, nombre es NOT NULL
SELECT * FROM producto WHERE nombre IS NULL;

-- Buscar productos con nombre
-- Resultado esperado: 6 filas
SELECT * FROM producto WHERE nombre IS NOT NULL;


-- Evaluar NULL con un dato de prueba (sin modificar TechStore)
-- Resultado esperado: 1 fila
SELECT 'Sin nombre' AS resultado FROM dual WHERE NULL IS NULL;

-- Comparar NULL utilizando =
-- Resultado esperado: 0 filas
SELECT 'Sin nombre' AS resultado FROM dual WHERE NULL = NULL;

-- Si se conserva stg_ventas de la importación desorganizada,
-- se pueden buscar teléfonos secundarios ausentes:
-- SELECT * FROM stg_ventas WHERE telefono_2 IS NULL;
-- SELECT * FROM stg_ventas WHERE telefono_2 IS NOT NULL;
