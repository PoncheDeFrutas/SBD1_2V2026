-- SBD1
-- Triggers 06 | COMMIT, ROLLBACK y manejo de errores
-- Requiere los triggers de INSERT y DELETE activos.
SET SERVEROUTPUT ON;

-- 1. La venta y el descuento quedan pendientes.
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (3, 350, 'PED02', 'PRO01');

SELECT * FROM inventario WHERE id_producto = 'PRO01';
-- Stock: 7.

ROLLBACK;
SELECT * FROM inventario WHERE id_producto = 'PRO01';
-- Stock: 10. El cambio del trigger también se revierte.

-- 2. Confirmar la venta.
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (3, 350, 'PED02', 'PRO01');

COMMIT;
ROLLBACK;

SELECT * FROM inventario WHERE id_producto = 'PRO01';
-- Stock confirmado: 7.

-- 3. Restablecer borrando el detalle; el trigger devuelve las unidades.
DELETE FROM detalle_pedido
WHERE pedido_id_pedido = 'PED02' AND producto_id_producto = 'PRO01';
COMMIT;

SELECT * FROM inventario WHERE id_producto = 'PRO01';
-- Stock: 10.

-- 4. Ejemplo opcional: capturar el error del trigger con PL/SQL.
-- Ejecutar sin cambios pendientes ajenos a esta práctica.
BEGIN
    INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
        VALUES (12, 350, 'PED02', 'PRO01');
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;
/

SELECT * FROM inventario WHERE id_producto = 'PRO01';
-- Stock: 10; no se registra la venta.
