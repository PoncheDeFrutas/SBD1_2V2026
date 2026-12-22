-- SBD1
-- Seguridad 09 | GRANT, REVOKE y roles
-- Ejecutar cada bloque en la conexión indicada.

-- 1. LAB_DB1: conceder lectura directa.
GRANT SELECT ON inventario TO auditor_ts;

-- AUDITOR_TS: comprobar la lectura.
-- SELECT * FROM LAB_DB1.inventario;
-- Error esperado: no tiene permiso de UPDATE.
-- UPDATE LAB_DB1.inventario SET stock = 20 WHERE id_producto = 'PRO01';

-- 2. LAB_DB1: retirar lectura directa.
REVOKE SELECT ON inventario FROM auditor_ts;

-- AUDITOR_TS: comprobar que ya no tiene lectura directa.
-- SELECT * FROM LAB_DB1.inventario;

-- 3. LAB_DB1: conceder lectura al rol.
GRANT SELECT ON inventario TO rol_auditor_ts;
GRANT SELECT ON producto TO rol_auditor_ts;

-- 4. SYSTEM: asignar el rol al auditor.
-- GRANT rol_auditor_ts TO auditor_ts;

-- 5. AUDITOR_TS: reconectar y comprobar.
-- SELECT * FROM LAB_DB1.producto;
-- SELECT * FROM LAB_DB1.inventario;
-- UPDATE LAB_DB1.inventario SET stock = 20 WHERE id_producto = 'PRO01';
-- Las consultas funcionan; UPDATE es rechazado.
