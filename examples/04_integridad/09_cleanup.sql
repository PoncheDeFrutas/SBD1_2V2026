-- SBD1
-- Integridad 09 | Limpieza de tablas auxiliares
-- Ejecutar despues de completar todas las pruebas
-- Verificar que no existan cambios pendientes

-- Eliminar las tablas auxiliares
DROP TABLE periodo_demo;
DROP TABLE dispositivo_demo;


-- Verificar las tablas existentes
SELECT table_name
FROM user_tables
ORDER BY table_name;


-- Verificar las restricciones de TechStore
SELECT table_name, constraint_name, constraint_type, status
FROM user_constraints
WHERE table_name = 'DETALLE_PEDIDO'
ORDER BY constraint_name;