-- SBD1
-- DDL 05 | Eliminación y Truncado de Tablas en Oracle

-- Crear table
CREATE TABLE eliminar_demo (
    id NUMBER(6,0) PRIMARY KEY,
    nombre VARCHAR2(100 CHAR) NOT NULL
);

-- Insertar Valores
INSERT INTO eliminar_demo VALUES (1, 'Juan Perez');
INSERT INTO eliminar_demo VALUES (2, 'Ana Gomez');
COMMIT;

-- Consultar Datos
SELECT * FROM eliminar_demo;

-- Delete como DML (que se puede revertir)
DELETE FROM eliminar_demo;
SELECT * FROM eliminar_demo;

-- ROLLBACK para revertir la eliminación
ROLLBACK;
SELECT * FROM eliminar_demo;


-- Truncate como DDL (que no se puede revertir)
TRUNCATE TABLE eliminar_demo;
ROLLBACK;
SELECT * FROM eliminar_demo;
DESCRIBE eliminar_demo;

-- DROP TABLE como DDL (que no se puede revertir)
DROP TABLE eliminar_demo;
SELECT table_name FROM user_tables WHERE table_name = 'ELIMINAR_DEMO';


-- SELECT * FROM eliminar_demo; -- ERROR: ORA-00942


