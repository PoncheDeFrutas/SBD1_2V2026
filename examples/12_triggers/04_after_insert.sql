-- SBD1
-- Triggers 04 | AFTER INSERT y descuento automático
-- Reemplaza al trigger BEFORE INSERT anterior.

CREATE OR REPLACE TRIGGER trg_detalle_stock
AFTER INSERT ON detalle_pedido
FOR EACH ROW
BEGIN
    UPDATE inventario SET stock = stock - :NEW.cantidad
    WHERE id_producto = :NEW.producto_id_producto
        AND stock >= :NEW.cantidad;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Stock insuficiente o no registrado');
    END IF;
END;
/

-- 1. Antes de vender: 10 unidades.
SELECT * FROM inventario WHERE id_producto = 'PRO01';

-- 2. Registrar la venta. No realizar otro UPDATE manual.
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (3, 350, 'PED02', 'PRO01');

-- El trigger deja el stock en 7.
SELECT * FROM inventario WHERE id_producto = 'PRO01';
SELECT * FROM detalle_pedido WHERE pedido_id_pedido = 'PED02';

ROLLBACK;
-- Vuelven las 10 unidades y desaparece la línea nueva.
SELECT * FROM inventario WHERE id_producto = 'PRO01';

-- 3. Intentar una venta superior a las existencias.
-- Error esperado: ORA-20001. Ejecutar el INSERT por separado.
-- INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
--     VALUES (12, 350, 'PED02', 'PRO01');

SELECT * FROM inventario WHERE id_producto = 'PRO01';
SELECT * FROM detalle_pedido WHERE pedido_id_pedido = 'PED02';
ROLLBACK;

-- El WHERE del UPDATE y SQL%ROWCOUNT evitan descontar si no hay stock.
-- La sentencia fallida tampoco inserta el detalle.
