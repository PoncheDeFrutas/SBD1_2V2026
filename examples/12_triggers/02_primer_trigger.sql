-- SBD1
-- Triggers 02 | Primer trigger, :OLD y :NEW
-- SQL Developer: usar F5 para ejecutar bloques con /.
SET SERVEROUTPUT ON;

-- 1. Trigger de sentencia: se ejecuta una vez por UPDATE.
CREATE OR REPLACE TRIGGER trg_inventario_demo
AFTER UPDATE ON inventario
BEGIN
    DBMS_OUTPUT.PUT_LINE('Inventario actualizado');
END;
/

UPDATE inventario SET stock = stock + 1 WHERE id_producto = 'PRO01';
ROLLBACK;

-- Una sentencia modifica dos filas, pero muestra un solo mensaje.
UPDATE inventario SET stock = stock + 1 WHERE id_producto IN ('PRO01', 'PRO02');
ROLLBACK;

-- 2. Reemplazarlo por un trigger de fila.
CREATE OR REPLACE TRIGGER trg_inventario_demo
AFTER UPDATE ON inventario
FOR EACH ROW
BEGIN
    DBMS_OUTPUT.PUT_LINE(:OLD.stock || ' -> ' || :NEW.stock);
END;
/

UPDATE inventario SET stock = stock - 3 WHERE id_producto = 'PRO01';
-- Salida: 10 -> 7.
ROLLBACK;

-- 3. Una sentencia, dos ejecuciones (una por fila afectada).
UPDATE inventario SET stock = stock + 1 WHERE id_producto IN ('PRO01', 'PRO02');
-- Salidas: 10 -> 11 y 15 -> 16 (orden no garantizado).
ROLLBACK;

DROP TRIGGER trg_inventario_demo;
