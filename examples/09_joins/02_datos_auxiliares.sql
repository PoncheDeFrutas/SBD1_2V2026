-- SBD1
-- Joins | Datos auxiliares de TechStore
-- Ejecutar una sola vez en el esquema de práctica.


-- Inventario de una importación pendiente de validar.
-- No tiene FK a PRODUCTO: puede contener códigos desconocidos.
CREATE TABLE inventario_demo (
    id_producto VARCHAR2(10 CHAR) PRIMARY KEY,
    nombre VARCHAR2(100 CHAR) NOT NULL,
    existencia NUMBER(10)
);

INSERT INTO inventario_demo (id_producto, nombre, existencia)
    VALUES ('PRO02', 'Mouse inalámbrico', NULL);
INSERT INTO inventario_demo (id_producto, nombre, existencia)
    VALUES ('PRO03', 'SSD 2 TB', 5);
INSERT INTO inventario_demo (id_producto, nombre, existencia)
    VALUES ('PRO07', 'Cable HDMI', 8);


-- Una línea de pedido pendiente de revisión.
CREATE TABLE linea_revision_demo (
    id_pedido VARCHAR2(10 CHAR),
    id_producto VARCHAR2(10 CHAR),
    PRIMARY KEY (id_pedido, id_producto)
);

INSERT INTO linea_revision_demo (id_pedido, id_producto)
    VALUES ('PED01', 'PRO02');


-- Rangos de precio de venta: mínimo incluido, máximo excluido.
CREATE TABLE rango_precio_demo (
    clasificacion VARCHAR2(30 CHAR) PRIMARY KEY,
    minimo NUMBER(10,2) NOT NULL,
    maximo NUMBER(10,2)
);

INSERT INTO rango_precio_demo (clasificacion, minimo, maximo)
    VALUES ('Económico', 0, 100);
INSERT INTO rango_precio_demo (clasificacion, minimo, maximo)
    VALUES ('Intermedio', 100, 500);
INSERT INTO rango_precio_demo (clasificacion, minimo, maximo)
    VALUES ('Alto', 500, NULL);

COMMIT;


-- Revisar los datos auxiliares.
SELECT * FROM inventario_demo ORDER BY id_producto;
SELECT * FROM linea_revision_demo;
SELECT * FROM rango_precio_demo ORDER BY minimo;
