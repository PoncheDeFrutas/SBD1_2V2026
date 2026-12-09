-- SBD1
-- Integridad 07 | Agregar restricciones a una tabla existente

-- Caso 1: Insertar un detalle de pedido con precio negativo 
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
    VALUES ('P-001', 'PR-03', 1, -850);
SELECT * FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-03';
COMMIT;

-- Caso 2: Agregar restricción CHECK para precio positivo
ALTER TABLE detalle_pedido ADD CONSTRAINT ck_detalle_precio
CHECK (precio_venta > 0);

-- Caso 3: Verificar que no haya registros con precio negativo
SELECT * FROM detalle_pedido WHERE precio_venta <= 0;
DELETE FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-03'
  AND cantidad = 1 AND precio_venta = -850;
COMMIT;
SELECT * FROM detalle_pedido WHERE precio_venta <= 0;

-- Caso 4: Probar la restricción con un precio negativo
ALTER TABLE detalle_pedido ADD CONSTRAINT ck_detalle_precio
CHECK (precio_venta > 0);


SAVEPOINT prueba_precio;



-- Caso 4.1: Insertar un detalle de pedido con precio negativo
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
    VALUES ('P-001', 'PR-03', 1, -850);

SELECT COUNT(*) AS total FROM detalle_pedido

WHERE id_pedido = 'P-001' AND id_producto = 'PR-03';

--- Caso 4.2: Insertar un detalle de pedido con precio positivo
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
    VALUES ('P-001', 'PR-03', 1, 850);

SELECT * FROM detalle_pedido

WHERE id_pedido = 'P-001' AND id_producto = 'PR-03';

ROLLBACK TO prueba_precio;

-- Caso 5: Agregar restricción NOT NULL a la columna serie de dispositivo_demo
ALTER TABLE dispositivo_demo MODIFY (serie CONSTRAINT nn_dispositivo_serie NOT NULL);
UPDATE dispositivo_demo SET serie = 'SN-013' WHERE id_demo = 13;
UPDATE dispositivo_demo SET serie = 'SN-014' WHERE id_demo = 14;
COMMIT;
ALTER TABLE dispositivo_demo MODIFY (serie CONSTRAINT nn_dispositivo_serie NOT NULL);
INSERT INTO dispositivo_demo (id_demo, serie)     VALUES (16, NULL);
SELECT COUNT(*) AS total FROM dispositivo_demo WHERE id_demo = 16;
