-- SBD1
-- Joins 06 | ON, USING, NATURAL JOIN y uniones no igualitarias

-- ON permite comparar columnas con distintos nombres.
-- Resultado esperado: 6 filas.
SELECT p.nombre AS producto, c.nombre AS categoria
FROM producto p
JOIN categoria c
    ON p.categoria_id_categoria = c.id_categoria
ORDER BY p.id_producto;


-- ¿Es suficiente comparar solo el pedido?
-- Resultado esperado: 2 filas (PED01 / PRO01 y PED01 / PRO02).
SELECT d.pedido_id_pedido, d.producto_id_producto
FROM lineas_revisadas r
JOIN detalle_pedido d
    ON d.pedido_id_pedido = r.id_pedido
ORDER BY d.producto_id_producto;


-- Comparar ambas columnas de la clave compuesta.
-- Resultado esperado: 1 fila (PED01 / PRO02).
SELECT d.pedido_id_pedido, d.producto_id_producto
FROM lineas_revisadas r
JOIN detalle_pedido d
    ON d.pedido_id_pedido = r.id_pedido
    AND d.producto_id_producto = r.id_producto;


-- USING: ambas tablas tienen una columna llamada id_persona.
-- En Oracle la columna común se escribe sin alias.
-- Resultado esperado: IDs 2 y 3.
SELECT id_persona, i.nombre, a.hora
FROM inscritos i
JOIN asistencia a
    USING (id_persona)
ORDER BY id_persona;


-- LEFT JOIN también puede utilizar USING.
-- Resultado esperado: IDs 1, 2 y 3.
SELECT id_persona, i.nombre, a.hora
FROM inscritos i
LEFT JOIN asistencia a
    USING (id_persona)
ORDER BY id_persona;


-- NATURAL JOIN: compara automáticamente todas las columnas comunes.
-- En estas tablas solo comparten id_persona.
-- Resultado esperado: IDs 2 y 3.
SELECT id_persona, i.nombre, a.hora
FROM inscritos i
NATURAL JOIN asistencia a
ORDER BY id_persona;


-- Variante con sede: ON compara solamente el identificador.
-- Resultado esperado: Luis y María, aunque sus sedes difieren para ID 3.
SELECT i.id_persona, i.nombre, a.hora, i.sede AS sede_inscrito,
       a.sede AS sede_asistencia
FROM inscritos_sede i
JOIN asistencia_sede a
    ON i.id_persona = a.id_persona
ORDER BY i.id_persona;


-- USING compara solo la columna indicada.
-- Resultado esperado: IDs 2 y 3.
SELECT id_persona, i.nombre, a.hora, i.sede AS sede_inscrito,
       a.sede AS sede_asistencia
FROM inscritos_sede i
JOIN asistencia_sede a
    USING (id_persona)
ORDER BY id_persona;


-- NATURAL JOIN ahora compara id_persona y sede.
-- Resultado esperado: solo Luis (2).
SELECT id_persona, i.nombre, a.hora, sede
FROM inscritos_sede i
NATURAL JOIN asistencia_sede a
ORDER BY id_persona;


-- Unión no igualitaria: clasificar el precio según un intervalo.
-- Resultado esperado: 65 y 99 -> Económico; 100 y 499 -> Intermedio;
--                     500 y 2000 -> Alto.
SELECT p.precio, r.clasificacion
FROM precio_demo p
JOIN rango_precio r
    ON p.precio >= r.minimo
    AND (p.precio < r.maximo OR r.maximo IS NULL)
ORDER BY p.precio;


-- Aplicar los mismos rangos al precio de venta de TechStore.
-- Resultado esperado: 12 filas, una por línea de pedido.
SELECT d.pedido_id_pedido, d.producto_id_producto,
       d.precio_venta, r.clasificacion
FROM detalle_pedido d
JOIN rango_precio r
    ON d.precio_venta >= r.minimo
    AND (d.precio_venta < r.maximo OR r.maximo IS NULL)
ORDER BY d.pedido_id_pedido, d.producto_id_producto;
