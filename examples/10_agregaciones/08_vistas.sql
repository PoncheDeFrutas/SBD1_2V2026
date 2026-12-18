-- SBD1
-- Agregaciones | Vistas

-- 1. Consultar los productos de Audio.
SELECT * FROM producto WHERE categoria_id_categoria = 'CAT11';

-- Guardar la misma consulta como vista.
CREATE OR REPLACE VIEW v_productos_cat11 AS
SELECT * FROM producto WHERE categoria_id_categoria = 'CAT11';

SELECT * FROM v_productos_cat11 ORDER BY id_producto;

-- 2. La vista refleja los cambios de la tabla base.
UPDATE producto SET nombre = 'Audífonos USB' WHERE id_producto = 'PRO11';
SELECT * FROM v_productos_cat11;
ROLLBACK;

-- 3. DML mediante una vista sencilla.
UPDATE v_productos_cat11 SET nombre = 'Micrófono USB' WHERE id_producto = 'PRO12';
INSERT INTO v_productos_cat11 (id_producto, nombre, categoria_id_categoria)
VALUES ('PRO99', 'Adaptador de audio', 'CAT11');
SELECT * FROM producto WHERE id_producto IN ('PRO12','PRO99');
DELETE FROM v_productos_cat11 WHERE id_producto = 'PRO99';
ROLLBACK;

-- 4. Vista agrupada.
CREATE OR REPLACE VIEW v_unidades_pedido_demo AS
SELECT pedido_id_pedido, SUM(cantidad) AS unidades FROM detalle_pedido
GROUP BY pedido_id_pedido;
SELECT * FROM v_unidades_pedido_demo ORDER BY pedido_id_pedido;
-- Error esperado: no se puede modificar una agregación directamente.
-- UPDATE v_unidades_pedido_demo SET unidades = 5 WHERE pedido_id_pedido = 'PED11';

-- 5. WITH CHECK OPTION.
CREATE OR REPLACE VIEW v_productos_cat11 AS
SELECT id_producto, nombre, categoria_id_categoria FROM producto
WHERE categoria_id_categoria = 'CAT11' WITH CHECK OPTION;
-- Error esperado: la fila dejaría de cumplir el filtro.
-- UPDATE v_productos_cat11 SET categoria_id_categoria = 'CAT12' WHERE id_producto = 'PRO11';

-- 6. WITH READ ONLY.
CREATE OR REPLACE VIEW v_productos_cat11 AS
SELECT id_producto, nombre FROM producto
WHERE categoria_id_categoria = 'CAT11' WITH READ ONLY;
-- Error esperado: vista de solo lectura.
-- UPDATE v_productos_cat11 SET nombre = 'Audio' WHERE id_producto = 'PRO11';
SELECT * FROM v_productos_cat11;
-- DROP VIEW elimina la definición, no las filas de PRODUCTO.
-- DROP VIEW v_productos_cat11;
