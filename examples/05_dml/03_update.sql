-- SBD1
-- DML 03 | Actualización de registros

-- Comprobar los registros originales
SELECT * FROM producto ORDER BY id_producto;
SELECT * FROM detalle_pedido ORDER BY id_pedido, id_producto;


-- Actualizar un registro
SELECT * FROM producto WHERE id_producto = 'PR-01';

UPDATE producto
SET nombre_producto = 'Teclado mecánico'
WHERE id_producto = 'PR-01';

SELECT * FROM producto WHERE id_producto = 'PR-01';

ROLLBACK;


-- Actualizar varias columnas de un registro
SELECT * FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-01';

UPDATE detalle_pedido
SET cantidad = 3,
    precio_venta = 140
WHERE id_pedido = 'P-001' AND id_producto = 'PR-01';

SELECT * FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-01';

ROLLBACK;


-- Actualizar utilizando el valor anterior
SELECT * FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-01';

UPDATE detalle_pedido
SET cantidad = cantidad + 1
WHERE id_pedido = 'P-001' AND id_producto = 'PR-01';

SELECT * FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-01';

ROLLBACK;


-- Actualizar varios registros
SELECT * FROM detalle_pedido WHERE id_pedido = 'P-001';

UPDATE detalle_pedido
SET cantidad = cantidad + 1
WHERE id_pedido = 'P-001';

SELECT * FROM detalle_pedido WHERE id_pedido = 'P-001';

ROLLBACK;


-- Actualizar registros que contienen NULL
SELECT * FROM dispositivo_dml WHERE estado IS NULL;

UPDATE dispositivo_dml
SET estado = 'DISPONIBLE'
WHERE estado IS NULL;

SELECT * FROM dispositivo_dml;

ROLLBACK;


-- Actualizar sin WHERE
-- Todos los registros se ven afectados
SELECT * FROM producto ORDER BY id_producto;

UPDATE producto
SET id_categoria = 'CAT-02';

SELECT * FROM producto ORDER BY id_producto;

ROLLBACK;

-- Comprobar que recuperamos los datos originales
SELECT * FROM producto ORDER BY id_producto;


-- Actualizar un registro que no existe
-- Resultado esperado: 0 filas actualizadas
UPDATE producto
SET nombre_producto = 'Impresora'
WHERE id_producto = 'PR-99';


-- Restricciones al momento de actualizar

-- Error: cantidad inválida. ORA-02290 (CK_DETALLE_CANTIDAD)
UPDATE detalle_pedido
SET cantidad = 0
WHERE id_pedido = 'P-001' AND id_producto = 'PR-01';

SELECT * FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-01';


-- Error: precio negativo. ORA-02290 (CK_DETALLE_PRECIO)
UPDATE detalle_pedido
SET precio_venta = -150
WHERE id_pedido = 'P-001' AND id_producto = 'PR-01';

SELECT * FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-01';


-- Error: categoría inexistente. ORA-02291 (FK_PRODUCTO_CATEGORIA)
UPDATE producto
SET id_categoria = 'CAT-99'
WHERE id_producto = 'PR-01';

SELECT * FROM producto WHERE id_producto = 'PR-01';


-- Error: nombre obligatorio. ORA-01407
UPDATE producto
SET nombre_producto = NULL
WHERE id_producto = 'PR-01';

SELECT * FROM producto WHERE id_producto = 'PR-01';


-- Error: serie duplicada. ORA-00001 (UQ_DISPOSITIVO_DML)
UPDATE dispositivo_dml
SET serie = 'SN-001'
WHERE id_dispositivo = 3;

SELECT * FROM dispositivo_dml;


-- Conservar los registros originales
ROLLBACK;