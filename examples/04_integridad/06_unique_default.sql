-- SBD1
-- Integridad 06 | UNIQUE, DEFAULT y NULL
-- Tabla independiente no modifica el modelo TechStore

-- Nueva tabla de Dispositivos
CREATE TABLE dispositivo_demo (
    id_demo NUMBER(6),
    serie VARCHAR2(30 CHAR),
    estado VARCHAR2(12 CHAR),
    CONSTRAINT pk_dispositivo PRIMARY KEY (id_demo),
    CONSTRAINT uq_dispositivo_serie UNIQUE (serie),
    CONSTRAINT ck_dispositivo_estado CHECK (estado IN ('DISPONIBLE', 'VENDIDO'))
);

-- Agregamos valores diferentes
INSERT INTO dispositivo_demo (id_demo, serie) VALUES (1, 'SN-001');
INSERT INTO dispositivo_demo (id_demo, serie) VALUES (2, 'SN-002');


-- Caso 1: Serie duplicada. ORA-00001 (UQ_DISPOSITIVO_SERIE)
INSERT INTO dispositivo_demo (id_demo, serie) VALUES (3, 'SN-001');
SELECT * FROM dispositivo_demo ORDER BY id_demo;
COMMIT;


-- MODIFY cambiar el valor por defecto de una columna existente
ALTER TABLE dispositivo_demo MODIFY estado DEFAULT 'DISPONIBLE';


-- Caso 2: Insertar un registro sin especificar el valor de estado
INSERT INTO dispositivo_demo (id_demo, serie) VALUES (10, 'SN-010');

-- Caso 3: Insertar un registro con estado
INSERT INTO dispositivo_demo (id_demo, serie, estado) VALUES (11, 'SN-011', 'VENDIDO');

-- Caso 4: Insertar un registro con estado NULL
INSERT INTO dispositivo_demo (id_demo, serie, estado) VALUES (12, 'SN-012', NULL);

-- Verificar los registros insertados
INSERT INTO dispositivo_demo (id_demo, serie) VALUES (13, NULL);
INSERT INTO dispositivo_demo (id_demo, serie) VALUES (14, NULL);

-- Caso 5: Insertar un registro con estado inválido
INSERT INTO dispositivo_demo (id_demo, serie, estado) VALUES (15, 'SN-015', 'RESERVADO');

-- Verificar los registros insertados
SELECT * FROM dispositivo_demo ORDER BY id_demo;
COMMIT;
