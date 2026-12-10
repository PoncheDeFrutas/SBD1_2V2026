-- SBD1
-- DML 01 | Inserción de registros

-- Comprobar que tenemos registros Originales
SELECT * FROM categoria ORDER BY id_categoria;
SELECT * FROM producto ORDER BY id_producto;
SELECT * FROM pedido ORDER BY id_pedido;
SELECT * FROM detalle_pedido ORDER BY id_pedido, id_producto;


-- Verificar si existe la tabla de ejemplo
SELECT table_name FROM user_tables WHERE table_name = 'DISPOSITIVO_DML';

-- Verificar que Constraints Tenemos (En qué estado y si están validadas)
SELECT constraint_name, status, validated FROM user_constraints;


-- Tabla de Ejemplo
CREATE TABLE dispositivo_dml (
    id_dispositivo NUMBER(6),
    serie VARCHAR2(30 CHAR),
    estado VARCHAR2(12 CHAR) DEFAULT 'DISPONIBLE',

    CONSTRAINT pk_dispositivo_dml PRIMARY KEY (id_dispositivo),
    CONSTRAINT uq_dispositivo_dml UNIQUE (serie),
    CONSTRAINT ck_dispositivo_dml CHECK (estado IN ('DISPONIBLE', 'VENDIDO'))
);


-- Insertar una categoria y después hacer una referencia
INSERT INTO categoria (id_categoria, nombre_categoria)
    VALUES ('CAT-03', 'Almacenamiento');

INSERT INTO producto (id_producto, nombre_producto, id_categoria)
    VALUES ('PR-04', 'MEMORIA', 'CAT-03');


-- Registrar el pedido a un cliente
INSERT INTO pedido (id_pedido, fecha, id_cliente)
    VALUES ('P-003', DATE '2026-12-09', 'C-01');

INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
    VALUES ('P-003', 'PR-02', 1, 79.50);


-- Insertar Datos con una columna que se puede omitir
INSERT INTO dispositivo_dml (id_dispositivo, serie) VALUES (1, 'SN-001');

INSERT INTO dispositivo_dml (id_dispositivo, estado) VALUES (2, 'VENDIDO');

INSERT INTO dispositivo_dml (id_dispositivo, serie, estado)
    VALUES (3, 'SN-003', NULL);

SELECT * FROM dispositivo_dml ORDER BY id_dispositivo;


-- Error: dato obligatorio omitido. ORA-01400
INSERT INTO categoria (id_categoria) VALUES ('CAT-04');

SELECT * FROM categoria WHERE id_categoria = 'CAT-04';


-- Verificar los registros insertados
SELECT * FROM categoria ORDER BY id_categoria;
SELECT * FROM producto ORDER BY id_producto;
SELECT * FROM pedido WHERE id_pedido = 'P-003';
SELECT * FROM detalle_pedido WHERE id_pedido = 'P-003';

COMMIT;