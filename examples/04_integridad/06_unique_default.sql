-- SBD1
-- Integridad 06 | UNIQUE, DEFAULT y NULL
-- Tabla independiente que no modifica el modelo TechStore

-- Nueva tabla de dispositivos
CREATE TABLE dispositivo_demo (
    id_demo NUMBER(6),
    serie VARCHAR2(30 CHAR),
    estado VARCHAR2(12 CHAR),
    CONSTRAINT pk_dispositivo PRIMARY KEY (id_demo),
    CONSTRAINT uq_dispositivo_serie UNIQUE (serie),
    CONSTRAINT ck_dispositivo_estado CHECK (estado IN ('DISPONIBLE', 'VENDIDO'))
);


-- Caso 1: Series diferentes. Aceptado
-- El estado queda NULL porque todavia no tiene DEFAULT.
INSERT INTO dispositivo_demo (id_demo, serie)
    VALUES (1, 'SN-001');

INSERT INTO dispositivo_demo (id_demo, serie)
    VALUES (2, 'SN-002');


-- Caso 2: Serie duplicada. ORA-00001 (UQ_DISPOSITIVO_SERIE)
INSERT INTO dispositivo_demo (id_demo, serie)
    VALUES (3, 'SN-001');

SELECT * FROM dispositivo_demo ORDER BY id_demo;

COMMIT;


-- MODIFY: cambiar el valor por defecto de una columna existente
ALTER TABLE dispositivo_demo
    MODIFY estado DEFAULT 'DISPONIBLE';


-- El DEFAULT no modifica los registros existentes
SELECT * FROM dispositivo_demo ORDER BY id_demo;


-- Caso 3: Omitir el estado. Se utiliza DISPONIBLE
INSERT INTO dispositivo_demo (id_demo, serie)
    VALUES (10, 'SN-010');


-- Caso 4: Especificar el estado
INSERT INTO dispositivo_demo (id_demo, serie, estado)
    VALUES (11, 'SN-011', 'VENDIDO');


-- Caso 5: Estado NULL explicito. Aceptado
-- DEFAULT no reemplaza un NULL explicito.
INSERT INTO dispositivo_demo (id_demo, serie, estado)
    VALUES (12, 'SN-012', NULL);


-- Caso 6: UNIQUE permite varios NULL en esta columna
INSERT INTO dispositivo_demo (id_demo, serie)
    VALUES (13, NULL);

INSERT INTO dispositivo_demo (id_demo, serie)
    VALUES (14, NULL);


-- Caso 7: Estado invalido.
-- ORA-02290 (CK_DISPOSITIVO_ESTADO)
INSERT INTO dispositivo_demo (id_demo, serie, estado)
    VALUES (15, 'SN-015', 'RESERVADO');


-- Verificar los registros insertados
SELECT * FROM dispositivo_demo ORDER BY id_demo;


-- Conservar los datos para el siguiente ejemplo
COMMIT;