-- SBD1
-- DML 04 | Eliminación de registros

-- Comprobar los registros originales
SELECT * FROM producto ORDER BY id_producto;
SELECT * FROM categoria ORDER BY id_categoria;
SELECT * FROM dispositivo_dml ORDER BY id_dispositivo;


-- Eliminar un registro
SELECT * FROM producto WHERE id_producto = 'PR-04';

DELETE FROM producto
WHERE id_producto = 'PR-04';

SELECT * FROM producto ORDER BY id_producto;

ROLLBACK;

SELECT * FROM producto WHERE id_producto = 'PR-04';


-- Eliminar varios registros utilizando una condición
SELECT * FROM dispositivo_dml WHERE estado = 'DISPONIBLE' OR estado IS NULL;

DELETE FROM dispositivo_dml
WHERE estado = 'DISPONIBLE' OR estado IS NULL;

SELECT * FROM dispositivo_dml;

ROLLBACK;


-- Eliminar un registro que no existe
-- Resultado esperado: 0 filas eliminadas
DELETE FROM producto WHERE id_producto = 'PR-99';


-- DELETE sin WHERE
-- Todos los registros se eliminan de la tabla
SELECT * FROM dispositivo_dml;

DELETE FROM dispositivo_dml;

SELECT * FROM dispositivo_dml;

-- La estructura de la tabla sigue existiendo
DESCRIBE dispositivo_dml;

ROLLBACK;

SELECT * FROM dispositivo_dml;


-- Eliminar registros que tienen dependencias

-- Error: existen productos asociados. ORA-02292 (FK_PRODUCTO_CATEGORIA)
SELECT * FROM producto WHERE id_categoria = 'CAT-03';

DELETE FROM categoria
WHERE id_categoria = 'CAT-03';


-- Eliminar primero el registro dependiente
SELECT * FROM detalle_pedido WHERE id_producto = 'PR-04';

DELETE FROM producto
WHERE id_producto = 'PR-04';


-- Eliminar después el registro padre
DELETE FROM categoria
WHERE id_categoria = 'CAT-03';

SELECT * FROM producto ORDER BY id_producto;
SELECT * FROM categoria ORDER BY id_categoria;

ROLLBACK;


-- Eliminar un pedido con registros asociados

-- Error: existen detalles asociados. ORA-02292 (FK_DETALLE_PEDIDO)
SELECT * FROM detalle_pedido WHERE id_pedido = 'P-003';

DELETE FROM pedido
WHERE id_pedido = 'P-003';


-- Eliminar primero los detalles
DELETE FROM detalle_pedido
WHERE id_pedido = 'P-003';

-- Eliminar después el pedido
DELETE FROM pedido
WHERE id_pedido = 'P-003';

SELECT * FROM pedido;
SELECT * FROM detalle_pedido;

ROLLBACK;


-- Eliminar definitivamente el producto PR-04
-- La categoría se conserva
SELECT * FROM producto WHERE id_producto = 'PR-04';
SELECT * FROM detalle_pedido WHERE id_producto = 'PR-04';

DELETE FROM producto
WHERE id_producto = 'PR-04';

SELECT * FROM producto ORDER BY id_producto;
SELECT * FROM categoria ORDER BY id_categoria;

COMMIT;