-- SBD1
-- Integridad 02 | PRIMARY KEY simple y compuesta

-- Crear un punto de guardado para deshacer los cambios si es necesario
SAVEPOINT prueba_pk;

-- Caso 1: Un identificador nuevo
INSERT INTO categoria (id_categoria, nombre_categoria)
    VALUES ('CAT-03', 'Almacenamiento');

SELECT * FROM categoria WHERE id_categoria = 'CAT-03';


-- Error 1: Un identificador ya existente. ORA-00001 (PK_CATEGORIA)
INSERT INTO categoria (id_categoria, nombre_categoria)
    VALUES ('CAT-01', 'Accesorios');

-- Verificar que no se insertó el registro duplicado
SELECT * FROM categoria WHERE id_categoria = 'CAT-01';


-- Error 2: Un identificador nulo. ORA-01400
INSERT INTO categoria (id_categoria, nombre_categoria)
    VALUES (NULL, 'Accesorios');

-- Verificar que no se insertó el registro nulo.
SELECT COUNT(*) AS total FROM categoria WHERE id_categoria IS NULL;


-- Caso 2: Una PK compuesta nueva
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
    VALUES ('P-001', 'PR-03', 1, 850);

-- Verificar que se insertó el registro correctamente
SELECT * FROM detalle_pedido WHERE id_pedido = 'P-001' AND id_producto = 'PR-03';


-- Error 3: Una PK compuesta ya existente. ORA-00001 (PK_DETALLE_PEDIDO)
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
    VALUES ('P-001', 'PR-01', 3, 150);

-- Verificar que no se insertó el registro duplicado
SELECT * FROM detalle_pedido WHERE id_pedido = 'P-001' AND id_producto = 'PR-01';


-- Conservar los datos iniciales; deshacer los casos positivos temporales
ROLLBACK TO prueba_pk;
