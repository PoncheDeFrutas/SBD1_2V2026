-- SBD1
-- Rendimiento de consultas

-- Crear datos de prueba
CREATE TABLE producto_prueba AS
SELECT LEVEL AS id_producto,
       'Producto ' || LEVEL AS nombre,
       MOD(LEVEL, 1000) + 1 AS precio
FROM dual
CONNECT BY LEVEL <= 1000000;

SELECT COUNT(*) FROM producto_prueba;

-- Actualizar estadísticas
BEGIN
    DBMS_STATS.GATHER_TABLE_STATS(USER, 'PRODUCTO_PRUEBA');
END;

-- Consulta sin índice
SELECT * FROM producto_prueba WHERE nombre = 'Producto 50000';

EXPLAIN PLAN FOR
SELECT * FROM producto_prueba WHERE nombre = 'Producto 50000';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);

-- Crear índice
CREATE INDEX idx_producto_prueba_nombre ON producto_prueba(nombre);

-- Consulta con índice
SELECT * FROM producto_prueba WHERE nombre = 'Producto 50000';

EXPLAIN PLAN FOR
SELECT * FROM producto_prueba WHERE nombre = 'Producto 50000';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);

-- Limpieza
DROP TABLE producto_prueba PURGE;
