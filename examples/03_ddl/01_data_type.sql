-- SBD1
-- DDL 01 | Tipos de Datos en Oracle

-- Crear una tabla de demostración con diferentes tipos de datos
CREATE TABLE tipos_demo (
    id NUMBER(6,0) PRIMARY KEY,
    texto_variable VARCHAR2(6 CHAR),
    texto_fijo CHAR(6 CHAR),
    precio NUMBER(6,2),
    cantidad NUMBER(6,0),
    fecha DATE,
    registro TIMESTAMP(3),
    descripcion CLOB,
    archivo BLOB
);

-- Insertar un registro de ejemplo en la tabla
INSERT INTO tipos_demo VALUES (
    1, 'ANA', 'ANA', 10.50, 100,
    TO_DATE('2026-12-08 17:30:45','YYYY-MM-DD HH24:MI:SS'),
    TIMESTAMP '2026-12-08 17:30:45.250',
    TO_CLOB('Descripcion de ejemplo'), EMPTY_BLOB()
);  COMMIT;


-- Consultar la tabla para ver los datos insertados
SELECT LENGTH(texto_variable) AS longitud_variable,
       LENGTH(texto_fijo) AS longitud_fija,
       '[' || texto_variable || ']' AS variable_visible,
       '[' || texto_fijo || ']' AS fijo_visible,
       precio, cantidad
FROM tipos_demo;

-- Consultar la tabla para ver los datos de fecha, timestamp, CLOB y BLOB
SELECT TO_CHAR(fecha,'YYYY-MM-DD HH24:MI:SS') AS fecha,
       TO_CHAR(registro,'YYYY-MM-DD HH24:MI:SS.FF3') AS registro,
       DBMS_LOB.GETLENGTH(descripcion) AS caracteres_clob,
       DBMS_LOB.GETLENGTH(archivo) AS bytes_blob
FROM tipos_demo;

-- Insert Basico
INSERT INTO tipos_demo (
    id, texto_variable, texto_fijo
) VALUES (
    2, 'Ana', 'Ana'
);  COMMIT;


-- Pruebas de Errores
-- ORA-12899: 7 caracteres exceden VARCHAR2(6 CHAR).
-- INSERT INTO tipos_demo (id, texto_variable) VALUES (2, 'ABCDEFG');
-- ORA-01438: NUMBER(6,2) solo permite 4 posiciones enteras.
-- INSERT INTO tipos_demo (id, precio) VALUES (3, 10000.00);