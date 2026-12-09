-- SBD1
-- Integridad 07 | Agregar restricciones a una tabla existente

-- Caso 1: Insertar un detalle con precio negativo. Aceptado
-- Todavia no existe una restriccion para el precio.
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
    VALUES ('P-001', 'PR-03', 1, -850);

SELECT * FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-03';

COMMIT;


-- Caso 2: Agregar una restriccion con datos invalidos.
-- ORA-02293: existen registros que incumplen la restriccion.
ALTER TABLE detalle_pedido
    ADD CONSTRAINT ck_detalle_precio CHECK (precio_venta > 0);


-- Caso 3: Identificar y eliminar el registro invalido
SELECT * FROM detalle_pedido WHERE precio_venta <= 0;

DELETE FROM detalle_pedido
WHERE id_pedido = 'P-001'
    AND id_producto = 'PR-03'
    AND cantidad = 1
    AND precio_venta = -850;


-- Verificar que no existan precios invalidos
SELECT * FROM detalle_pedido WHERE precio_venta <= 0;

COMMIT;


-- Caso 4: Agregar la restriccion nuevamente. Aceptado
ALTER TABLE detalle_pedido
    ADD CONSTRAINT ck_detalle_precio CHECK (precio_venta > 0);


SAVEPOINT prueba_precio;


-- Caso 5: Insertar un precio negativo.
-- ORA-02290 (CK_DETALLE_PRECIO)
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
    VALUES ('P-001', 'PR-03', 1, -850);

SELECT COUNT(*) AS total FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-03';


-- Caso 6: Insertar un precio positivo. Aceptado
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
    VALUES ('P-001', 'PR-03', 1, 850);

SELECT * FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-03';


-- Conservar los datos iniciales de TechStore
ROLLBACK TO prueba_precio;


-- Caso 7: Agregar NOT NULL a una columna con valores nulos.
-- ORA-02296: existen registros con serie NULL.
ALTER TABLE dispositivo_demo
    MODIFY (serie CONSTRAINT nn_dispositivo_serie NOT NULL);


-- Identificar los registros con serie NULL
SELECT * FROM dispositivo_demo WHERE serie IS NULL;


-- Corregir los registros existentes
UPDATE dispositivo_demo
SET serie = 'SN-013'
WHERE id_demo = 13;

UPDATE dispositivo_demo
SET serie = 'SN-014'
WHERE id_demo = 14;


-- Verificar que ya no existan series nulas
SELECT * FROM dispositivo_demo WHERE serie IS NULL;

COMMIT;


-- Caso 8: Agregar NOT NULL nuevamente. Aceptado
ALTER TABLE dispositivo_demo
    MODIFY (serie CONSTRAINT nn_dispositivo_serie NOT NULL);


-- Caso 9: Insertar una serie nula. ORA-01400
INSERT INTO dispositivo_demo (id_demo, serie)
    VALUES (16, NULL);


-- Resultado esperado: 0
SELECT COUNT(*) AS total
FROM dispositivo_demo
WHERE id_demo = 16;