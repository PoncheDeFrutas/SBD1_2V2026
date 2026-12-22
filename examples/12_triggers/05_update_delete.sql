-- SBD1
-- Triggers 05 | AFTER UPDATE y AFTER DELETE
-- Requiere que el trigger de INSERT (04) esté activo.

-- 1. Al eliminar un detalle, devolver las unidades al inventario.
CREATE OR REPLACE TRIGGER trg_detalle_devolver
AFTER DELETE ON detalle_pedido
FOR EACH ROW
BEGIN
    UPDATE inventario SET stock = stock + :OLD.cantidad
    WHERE id_producto = :OLD.producto_id_producto;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Producto sin inventario');
    END IF;
END;
/

-- 2. Al cambiar la cantidad, ajustar la diferencia.
CREATE OR REPLACE TRIGGER trg_detalle_ajustar
AFTER UPDATE ON detalle_pedido
FOR EACH ROW
BEGIN
    -- En este ejemplo no se permite cambiar el producto del detalle.
    IF :NEW.producto_id_producto <> :OLD.producto_id_producto THEN
        RAISE_APPLICATION_ERROR(-20003, 'No se puede cambiar el producto');
    END IF;

    IF :NEW.cantidad <> :OLD.cantidad THEN
        UPDATE inventario SET stock = stock + :OLD.cantidad - :NEW.cantidad
        WHERE id_producto = :NEW.producto_id_producto
            AND stock + :OLD.cantidad >= :NEW.cantidad;

        IF SQL%ROWCOUNT = 0 THEN
            RAISE_APPLICATION_ERROR(-20001, 'Stock insuficiente o no registrado');
        END IF;
    END IF;
END;
/

-- 3. INSERT: vender 3 y dejar stock en 7.
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (3, 350, 'PED02', 'PRO01');

SELECT * FROM inventario WHERE id_producto = 'PRO01';

-- 4. UPDATE: aumentar de 3 a 5 unidades. Stock: 5.
UPDATE detalle_pedido SET cantidad = 5
WHERE pedido_id_pedido = 'PED02' AND producto_id_producto = 'PRO01';

SELECT * FROM inventario WHERE id_producto = 'PRO01';

-- 5. UPDATE: disminuir de 5 a 2 unidades. Stock: 8.
UPDATE detalle_pedido SET cantidad = 2
WHERE pedido_id_pedido = 'PED02' AND producto_id_producto = 'PRO01';

SELECT * FROM inventario WHERE id_producto = 'PRO01';

-- 6. Intentar cambiar de 2 a 11 unidades. Error esperado: ORA-20001.
-- UPDATE detalle_pedido SET cantidad = 11
-- WHERE pedido_id_pedido = 'PED02' AND producto_id_producto = 'PRO01';

-- 7. DELETE: devolver las 2 unidades. Stock: 10.
DELETE FROM detalle_pedido
WHERE pedido_id_pedido = 'PED02' AND producto_id_producto = 'PRO01';

SELECT * FROM inventario WHERE id_producto = 'PRO01';

ROLLBACK;
