-- SBD1
-- Triggers 07 | Consultar, desactivar y activar

SELECT trigger_name, triggering_event, status FROM user_triggers
WHERE trigger_name IN ('TRG_DETALLE_STOCK', 'TRG_DETALLE_DEVOLVER', 'TRG_DETALLE_AJUSTAR');

-- Consultar errores de compilación (debe devolver 0 filas).
SELECT name, line, text FROM user_errors WHERE type = 'TRIGGER'
AND name IN ('TRG_DETALLE_STOCK', 'TRG_DETALLE_DEVOLVER', 'TRG_DETALLE_AJUSTAR');

-- Desactivar temporalmente el trigger de descuento.
ALTER TRIGGER trg_detalle_stock DISABLE;

-- Al quedar desactivado, el INSERT no descuenta.
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (3, 350, 'PED02', 'PRO01');

SELECT * FROM inventario WHERE id_producto = 'PRO01';
-- Stock: 10 en lugar de 7.

-- Revertir ANTES de activar: ALTER TRIGGER implica COMMIT.
ROLLBACK;

ALTER TRIGGER trg_detalle_stock ENABLE;

SELECT trigger_name, status FROM user_triggers
WHERE trigger_name = 'TRG_DETALLE_STOCK';

-- DROP TRIGGER elimina el objeto (se muestra en la limpieza).
