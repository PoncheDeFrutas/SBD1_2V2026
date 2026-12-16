-- SBD1
-- Joins 05 | Buscar filas sin pareja

-- ¿Quién se inscribió y no asistió?
-- Resultado esperado: Ana (1).
SELECT i.id_persona AS id_inscrito, a.id_persona AS id_asistencia,
       i.nombre, a.hora
FROM inscritos i
LEFT JOIN asistencia a
    ON i.id_persona = a.id_persona
WHERE a.id_persona IS NULL;


-- ¿Quién asistió sin inscribirse?
-- Resultado esperado: ID 4.
SELECT i.id_persona AS id_inscrito, a.id_persona AS id_asistencia,
       i.nombre, a.hora
FROM inscritos i
RIGHT JOIN asistencia a
    ON i.id_persona = a.id_persona
WHERE i.id_persona IS NULL;


-- ¿Quién aparece en una sola lista?
-- Resultado esperado: IDs 1 y 4.
SELECT i.id_persona AS id_inscrito, a.id_persona AS id_asistencia,
       i.nombre, a.hora
FROM inscritos i
FULL OUTER JOIN asistencia a
    ON i.id_persona = a.id_persona
WHERE i.id_persona IS NULL OR a.id_persona IS NULL
ORDER BY COALESCE(i.id_persona, a.id_persona);


-- TechStore: buscar categorías que todavía no tienen productos.
-- Con los datos originales hay 0 filas.
SELECT c.id_categoria, c.nombre AS categoria
FROM categoria c
LEFT JOIN producto p
    ON c.id_categoria = p.categoria_id_categoria
WHERE p.id_producto IS NULL;


-- Probar una categoría sin productos sin alterar los datos originales.
-- Ejecutar todo el bloque en la misma conexión; CAT99 debe estar libre.
SAVEPOINT demo_categoria;

INSERT INTO categoria (id_categoria, nombre)
    VALUES ('CAT99', 'Accesorios');

-- Resultado esperado: CAT99 se conserva; producto es NULL (7 filas).
SELECT c.nombre AS categoria, p.nombre AS producto
FROM categoria c
LEFT JOIN producto p
    ON c.id_categoria = p.categoria_id_categoria
ORDER BY c.id_categoria, p.id_producto;

-- Resultado esperado: solamente CAT99.
SELECT c.id_categoria, c.nombre AS categoria
FROM categoria c
LEFT JOIN producto p
    ON c.id_categoria = p.categoria_id_categoria
WHERE p.id_producto IS NULL;

ROLLBACK TO demo_categoria;

-- La FK obligatoria impide que exista un producto con una categoría inexistente.
-- Por eso no se crean productos huérfanos para demostrar RIGHT o FULL JOIN.
