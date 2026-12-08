-- SBD1
-- DDL 03 | 

-- Creación de Tablas con Dependencias en Oracle

-- ERROR: ORA-00942: tabla o vista a una no existe
CREATE TABLE producto_dep_demo (
    id_producto VARCHAR2(10 CHAR) PRIMARY KEY,
    nombre_producto VARCHAR2(100 CHAR) NOT NULL,
    id_categoria VARCHAR2(10 CHAR) NOT NULL,

    FOREIGN KEY (id_categoria) REFERENCES categoria_dep_demo(id_categoria)
);


-- Orden Correcto
CREATE TABLE categoria_dep_demo (
    id_categoria VARCHAR2(10 CHAR) PRIMARY KEY,
    nombre_categoria VARCHAR2(100 CHAR) NOT NULL
);


-- Primera Forma
CREATE TABLE producto_dep_demo (
    id_producto VARCHAR2(10 CHAR) PRIMARY KEY,
    nombre_producto VARCHAR2(100 CHAR) NOT NULL,
    id_categoria VARCHAR2(10 CHAR) NOT NULL,

    CONSTRAINT fk_prod_dep_demo FOREIGN KEY (id_categoria) 
        REFERENCES categoria_dep_demo(id_categoria)
);

-- Segunda Forma

CREATE TABLE producto_dep_demo (
    id_producto VARCHAR2(10 CHAR) PRIMARY KEY,
    nombre_producto VARCHAR2(100 CHAR) NOT NULL,
    id_categoria VARCHAR2(10 CHAR) NOT NULL
);

ALTER TABLE producto_dep_demo
    ADD CONSTRAINT fk_prod_dep_demo FOREIGN KEY (id_categoria) 
        REFERENCES categoria_dep_demo(id_categoria);

-- Comprobación
SELECT
    table_name,
    constraint_name,
    constraint_type,
    status
FROM user_constraints
WHERE table_name IN (
    'CATEGORIA_DEP_DEMO',
    'PRODUCTO_DEP_DEMO'
)
ORDER BY table_name, constraint_name;

-- ELIMINACIÓN
DROP TABLE producto_dep_demo;