-- SBD1
-- DDL 04 | Alteración de Tablas en Oracle

CREATE TABLE contacto_demo (
    id_contacto NUMBER(6,0) PRIMARY KEY,
    nombre_contacto VARCHAR2(100 CHAR) NOT NULL
);

-- Mostrar la estructura de la tabla
DESCRIBE contacto_demo;

-- Agregar una nueva columna a la tabla existente
ALTER TABLE contacto_demo ADD telefono VARCHAR2(20 CHAR);
DESCRIBE contacto_demo;

-- Modificar la definición de una columna existente
ALTER TABLE contacto_demo MODIFY nombre_contacto VARCHAR2(150 CHAR);
DESCRIBE contacto_demo;

-- Insertar Datos Minimos
INSERT INTO contacto_demo VALUES (1, 'Juan Perez', '5555-1234');
COMMIT;

-- Verificar los datos insertados
ALTER TABLE contacto_demo RENAME COLUMN telefono TO numero_telefono;
SELECT * FROM contacto_demo;

--- Eliminar una columna de la tabla
ALTER TABLE contacto_demo DROP COLUMN numero_telefono;
SELECT * FROM contacto_demo;

