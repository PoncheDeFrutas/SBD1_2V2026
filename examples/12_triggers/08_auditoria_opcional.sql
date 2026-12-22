-- SBD1
-- Triggers 08 | Auditoría de existencias (opcional)
-- Si se necesita guardar un historial, usar una tabla auxiliar de práctica.
-- No modifica el modelo base. Ejecutar una sola vez.

CREATE TABLE historial_stock_demo (
    id_historial NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_producto VARCHAR2(10 CHAR) NOT NULL,
    stock_anterior NUMBER(10) NOT NULL,
    stock_nuevo NUMBER(10) NOT NULL,
    fecha DATE DEFAULT SYSDATE NOT NULL
);

CREATE OR REPLACE TRIGGER trg_historial_stock
AFTER UPDATE OF stock ON inventario
FOR EACH ROW
BEGIN
    IF :OLD.stock <> :NEW.stock THEN
        INSERT INTO historial_stock_demo (id_producto, stock_anterior, stock_nuevo)
        VALUES (:NEW.id_producto, :OLD.stock, :NEW.stock);
    END IF;
END;
/

-- 1. Una venta dispara el descuento y registra el cambio de inventario.
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (3, 350, 'PED02', 'PRO01');

SELECT * FROM inventario WHERE id_producto = 'PRO01';
SELECT * FROM historial_stock_demo;
-- Stock 7; historial 10 -> 7, ambos pendientes.

ROLLBACK;
SELECT * FROM historial_stock_demo;
-- El historial también desaparece.

-- 2. Confirmar un cambio de inventario.
UPDATE inventario SET stock = stock + 2 WHERE id_producto = 'PRO01';
COMMIT;

SELECT * FROM historial_stock_demo;
-- Historial: 10 -> 12.

-- 3. Restablecer el inventario. Se registra también ese cambio.
UPDATE inventario SET stock = 10 WHERE id_producto = 'PRO01';
COMMIT;

SELECT * FROM historial_stock_demo ORDER BY id_historial;
