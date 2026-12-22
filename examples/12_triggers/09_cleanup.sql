-- SBD1
-- Triggers | Limpieza opcional
-- Ejecutar solo los DROP de los objetos que se hayan creado.
-- ROLLBACK antes del DDL para evitar confirmar cambios pendientes.
ROLLBACK;

-- 1. Eliminar triggers antes de restaurar las filas.
DROP TRIGGER trg_detalle_stock;
DROP TRIGGER trg_detalle_devolver;
DROP TRIGGER trg_detalle_ajustar;

-- Si se ejecutó el ejemplo opcional de auditoría:
-- DROP TRIGGER trg_historial_stock;
-- DROP TABLE historial_stock_demo;

-- Si quedó el trigger del primer ejemplo:
-- DROP TRIGGER trg_inventario_demo;

-- 2. Restablecer únicamente las filas de práctica.
DELETE FROM detalle_pedido
WHERE pedido_id_pedido = 'PED02' AND producto_id_producto = 'PRO01';

UPDATE inventario SET stock = 10 WHERE id_producto = 'PRO01';
UPDATE inventario SET stock = 15 WHERE id_producto = 'PRO02';

COMMIT;

-- Se conserva la tabla INVENTARIO y el dataset de TechStore.
