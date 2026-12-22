-- SBD1
-- Triggers 01 | Datos iniciales
-- Requisito: 11_transacciones_seguridad/01_inventario_ddl.sql y 02_initial_data.sql.
-- Ejecutar antes de crear triggers. Si ya existen, hacer primero 09_cleanup.sql.

ROLLBACK;

DELETE FROM detalle_pedido
WHERE pedido_id_pedido = 'PED02' AND producto_id_producto = 'PRO01';

UPDATE inventario SET stock = 10 WHERE id_producto = 'PRO01';
UPDATE inventario SET stock = 15 WHERE id_producto = 'PRO02';
COMMIT;

SELECT * FROM inventario ORDER BY id_producto;
SELECT * FROM detalle_pedido WHERE pedido_id_pedido = 'PED02';

-- Si falta el privilegio CREATE TRIGGER, pedir a SYSTEM en FREEPDB1:
-- GRANT CREATE TRIGGER TO LAB_DB1;
