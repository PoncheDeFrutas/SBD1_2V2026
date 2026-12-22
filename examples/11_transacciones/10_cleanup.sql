-- SBD1
-- Transacciones y seguridad | Limpieza opcional
-- LAB_DB1. Solo antes de crear los triggers de la siguiente sesión.

ROLLBACK;

DELETE FROM detalle_pedido
WHERE pedido_id_pedido = 'PED02' AND producto_id_producto = 'PRO01';

UPDATE inventario SET stock = 10 WHERE id_producto = 'PRO01';
COMMIT;

-- Mantener INVENTARIO para la siguiente sesión.

-- SYSTEM en FREEPDB1: eliminar únicamente las cuentas de práctica creadas.
-- Cerrar primero la conexión de auditor_ts.
-- DROP USER auditor_ts;
-- DROP ROLE rol_auditor_ts;

-- Conservar CREATE TRIGGER de LAB_DB1 para la sesión 15.
