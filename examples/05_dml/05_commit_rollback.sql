-- SBD1
-- DML 05 | COMMIT, ROLLBACK y SAVEPOINT

-- Comprobar los registros originales
SELECT * FROM producto ORDER BY id_producto;


-- ROLLBACK: deshacer un cambio
UPDATE producto
SET nombre_producto = 'Teclado mecánico'
WHERE id_producto = 'PR-01';

SELECT * FROM producto WHERE id_producto = 'PR-01';

ROLLBACK;

-- Comprobar que recuperamos el nombre original
SELECT * FROM producto WHERE id_producto = 'PR-01';


-- Deshacer varias operaciones
UPDATE producto
SET nombre_producto = 'Monitor LED'
WHERE id_producto = 'PR-03';

UPDATE producto
SET nombre_producto = 'Ratón inalámbrico'
WHERE id_producto = 'PR-02';

SELECT * FROM producto ORDER BY id_producto;

ROLLBACK;

SELECT * FROM producto ORDER BY id_producto;


-- SAVEPOINT: crear un punto de guardado
SAVEPOINT datos_originales;

UPDATE producto
SET nombre_producto = 'Monitor LED'
WHERE id_producto = 'PR-03';

SAVEPOINT cambio_monitor;

UPDATE producto
SET nombre_producto = 'Ratón inalámbrico'
WHERE id_producto = 'PR-02';

SELECT * FROM producto ORDER BY id_producto;


-- Deshacer solamente el último cambio
ROLLBACK TO cambio_monitor;

SELECT * FROM producto ORDER BY id_producto;


-- Regresar al estado original
ROLLBACK TO datos_originales;

SELECT * FROM producto ORDER BY id_producto;

ROLLBACK;


-- COMMIT: confirmar un cambio
UPDATE producto
SET nombre_producto = 'Teclado mecánico'
WHERE id_producto = 'PR-01';

SELECT * FROM producto WHERE id_producto = 'PR-01';

COMMIT;


-- Intentar deshacer un cambio confirmado
ROLLBACK;

-- El cambio se mantiene porque ya fue confirmado
SELECT * FROM producto WHERE id_producto = 'PR-01';