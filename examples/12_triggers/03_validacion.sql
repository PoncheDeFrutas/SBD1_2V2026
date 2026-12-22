-- SBD1
-- Triggers 03 | BEFORE INSERT y validación
-- Primera versión: solo comprobar existencias; todavía no descontar stock.

CREATE OR REPLACE TRIGGER trg_detalle_stock
BEFORE INSERT ON detalle_pedido
FOR EACH ROW
DECLARE
    v_stock inventario.stock%TYPE;
BEGIN
    SELECT stock INTO v_stock FROM inventario
    WHERE id_producto = :NEW.producto_id_producto;

    IF :NEW.cantidad > v_stock THEN
        RAISE_APPLICATION_ERROR(-20001, 'Stock insuficiente');
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20002, 'Producto sin inventario');
END;
/

-- 1. Venta válida: 3 de las 10 unidades disponibles.
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (3, 350, 'PED02', 'PRO01');

SELECT * FROM detalle_pedido WHERE pedido_id_pedido = 'PED02';
SELECT * FROM inventario WHERE id_producto = 'PRO01';
-- El stock aún es 10: este trigger solamente valida.
ROLLBACK;

-- 2. Venta inválida: 12 unidades.
-- Error esperado: ORA-20001. Ejecutar el INSERT por separado.
-- INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
--     VALUES (12, 350, 'PED02', 'PRO01');

SELECT * FROM detalle_pedido WHERE pedido_id_pedido = 'PED02';
ROLLBACK;

-- Esta primera versión no reserva ni descuenta unidades.
-- En el siguiente archivo se reemplaza por una operación atómica.
