-- SBD1
-- DDL 02 | Creación de Tablas en Oracle


-- Crear una tabla de demostración para categorías
CREATE TABLE categoria_demo (
    id_categoria VARCHAR2(10 CHAR),
    nombre_categoria VARCHAR2(100 CHAR) NOT NULL,

    CONSTRAINT pk_categoria_demo PRIMARY KEY (id_categoria)
);

-- Mostrar la estructura de la tabla
DESCRIBE categoria_demo; 

-- Mostrar los datos de la tabla
SELECT * FROM categoria_demo; --