-- SBD1
-- Seguridad 08 | Usuarios y roles
-- Ejecutar como SYSTEM conectado a FREEPDB1.
-- Usar una clave de práctica propia y crear las cuentas una sola vez.

CREATE USER auditor_ts IDENTIFIED BY "Cambiar_Clave_2026";
GRANT CREATE SESSION TO auditor_ts;

CREATE ROLE rol_auditor_ts;

-- Privilegio necesario para la sesión siguiente.
GRANT CREATE TRIGGER TO LAB_DB1;

-- Probar desde una nueva conexión de auditor_ts a FREEPDB1.
-- SELECT * FROM LAB_DB1.inventario;
-- Error esperado: aún no tiene permiso sobre la tabla.
