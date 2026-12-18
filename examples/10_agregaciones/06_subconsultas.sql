-- SBD1
-- Agregaciones | Subconsultas

-- 1. Obtener el promedio. Resultado: 2.
SELECT AVG(cantidad) FROM detalle_pedido;

-- 2. Usar el promedio manualmente.
SELECT * FROM detalle_pedido WHERE cantidad > 2;

-- 3. Reemplazar el valor fijo por una subconsulta.
SELECT * FROM detalle_pedido WHERE cantidad > (SELECT AVG(cantidad) FROM detalle_pedido);

-- 4. Obtener los productos de PED11.
SELECT producto_id_producto
FROM detalle_pedido
WHERE pedido_id_pedido = 'PED11';

-- 5. Buscar sus nombres con IN.
SELECT nombre FROM producto WHERE id_producto IN ('PRO11', 'PRO12');

-- 6. Reemplazar la lista fija por una subconsulta.
SELECT nombre FROM producto
WHERE id_producto
IN (SELECT producto_id_producto FROM detalle_pedido WHERE pedido_id_pedido = 'PED11');

-- 7. Productos vendidos.
SELECT nombre
FROM producto
WHERE id_producto IN (SELECT producto_id_producto FROM detalle_pedido);

-- 8. La misma búsqueda con EXISTS.
SELECT p.nombre FROM producto p
WHERE EXISTS (SELECT 1 FROM detalle_pedido d WHERE d.producto_id_producto = p.id_producto);

-- 9. Productos no vendidos. PRO16 y PRO17.
SELECT nombre FROM producto WHERE id_producto NOT IN (SELECT producto_id_producto FROM detalle_pedido);

-- 10. La misma búsqueda con NOT EXISTS.
SELECT p.nombre FROM producto p
WHERE NOT EXISTS (SELECT 1 FROM detalle_pedido d WHERE d.producto_id_producto = p.id_producto);

-- 11. NOT IN con NULL: ninguna fila.
SELECT nombre FROM producto WHERE id_producto NOT IN ('PRO11', NULL);

-- 12. Error: la subconsulta devuelve varias filas (ORA-01427).
-- SELECT nombre FROM producto WHERE id_producto = (SELECT producto_id_producto FROM detalle_pedido);
-- Corrección: usar IN (consulta 7).
