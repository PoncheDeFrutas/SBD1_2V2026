-- SBD1
-- Backend 05 | Trigger de inventario

CREATE OR REPLACE TRIGGER trg_backend_stock
AFTER INSERT ON detalle_pedido
FOR EACH ROW
BEGIN
    IF :NEW.cantidad NOT BETWEEN 1 AND 999 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Cantidad fuera de rango');
    END IF;

    UPDATE inventario SET stock = stock - :NEW.cantidad
    WHERE id_producto = :NEW.id_producto
        AND stock >= :NEW.cantidad;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Stock insuficiente o no registrado');
    END IF;
END;

