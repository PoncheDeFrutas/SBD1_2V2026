-- SBD1
-- Joins 02 | Datos auxiliares para demostrar uniones

-- Inscritos y asistencia son listas independientes.
-- No se define una FK entre ellas: ambas pueden tener IDs sin pareja.
CREATE TABLE inscritos (
    id_persona NUMBER(10) PRIMARY KEY,
    nombre VARCHAR2(100 CHAR) NOT NULL
);

CREATE TABLE asistencia (
    id_persona NUMBER(10) PRIMARY KEY,
    hora VARCHAR2(5 CHAR)
);

INSERT INTO inscritos (id_persona, nombre) VALUES (1, 'Ana');
INSERT INTO inscritos (id_persona, nombre) VALUES (2, 'Luis');
INSERT INTO inscritos (id_persona, nombre) VALUES (3, 'María');

INSERT INTO asistencia (id_persona, hora) VALUES (2, '08:00');
INSERT INTO asistencia (id_persona, hora) VALUES (3, '08:10');
INSERT INTO asistencia (id_persona, hora) VALUES (4, '08:15');


-- Variante para comparar USING y NATURAL JOIN con dos columnas comunes
CREATE TABLE inscritos_sede (
    id_persona NUMBER(10) PRIMARY KEY,
    nombre VARCHAR2(100 CHAR) NOT NULL,
    sede VARCHAR2(10 CHAR) NOT NULL
);

CREATE TABLE asistencia_sede (
    id_persona NUMBER(10) PRIMARY KEY,
    hora VARCHAR2(5 CHAR),
    sede VARCHAR2(10 CHAR) NOT NULL
);

INSERT INTO inscritos_sede (id_persona, nombre, sede) VALUES (1, 'Ana', 'A');
INSERT INTO inscritos_sede (id_persona, nombre, sede) VALUES (2, 'Luis', 'A');
INSERT INTO inscritos_sede (id_persona, nombre, sede) VALUES (3, 'María', 'A');

INSERT INTO asistencia_sede (id_persona, hora, sede) VALUES (2, '08:00', 'A');
INSERT INTO asistencia_sede (id_persona, hora, sede) VALUES (3, '08:10', 'B');
INSERT INTO asistencia_sede (id_persona, hora, sede) VALUES (4, '08:15', 'A');


-- Línea revisada: permite demostrar la relación por clave compuesta
CREATE TABLE lineas_revisadas (
    id_pedido VARCHAR2(10 CHAR) NOT NULL,
    id_producto VARCHAR2(10 CHAR) NOT NULL,
    CONSTRAINT lineas_revisadas_pk PRIMARY KEY (id_pedido, id_producto)
);

INSERT INTO lineas_revisadas (id_pedido, id_producto)
    VALUES ('PED01', 'PRO02');


-- Precios didácticos: PRODUCTO no tiene una columna precio en el DDL.
CREATE TABLE precio_demo (
    precio NUMBER(10,2) PRIMARY KEY
);

INSERT INTO precio_demo (precio) VALUES (65);
INSERT INTO precio_demo (precio) VALUES (99);
INSERT INTO precio_demo (precio) VALUES (100);
INSERT INTO precio_demo (precio) VALUES (499);
INSERT INTO precio_demo (precio) VALUES (500);
INSERT INTO precio_demo (precio) VALUES (2000);


-- Rangos sin traslape: [minimo, maximo); NULL indica que no hay techo.
CREATE TABLE rango_precio (
    clasificacion VARCHAR2(30 CHAR) PRIMARY KEY,
    minimo NUMBER(10,2) NOT NULL,
    maximo NUMBER(10,2),
    CONSTRAINT ck_rango_precio CHECK (maximo > minimo)
);

INSERT INTO rango_precio (clasificacion, minimo, maximo)
    VALUES ('Económico', 0, 100);

INSERT INTO rango_precio (clasificacion, minimo, maximo)
    VALUES ('Intermedio', 100, 500);

INSERT INTO rango_precio (clasificacion, minimo, maximo)
    VALUES ('Alto', 500, NULL);


-- Colores disponibles para combinar con productos del catálogo
CREATE TABLE color_demo (
    color VARCHAR2(20 CHAR) PRIMARY KEY
);

INSERT INTO color_demo (color) VALUES ('Azul');
INSERT INTO color_demo (color) VALUES ('Verde');


-- Verificar los datos
SELECT * FROM inscritos ORDER BY id_persona;
SELECT * FROM asistencia ORDER BY id_persona;
SELECT * FROM inscritos_sede ORDER BY id_persona;
SELECT * FROM asistencia_sede ORDER BY id_persona;
SELECT * FROM lineas_revisadas ORDER BY id_pedido, id_producto;
SELECT * FROM precio_demo ORDER BY precio;
SELECT * FROM rango_precio ORDER BY minimo;
SELECT * FROM color_demo ORDER BY color;

COMMIT;
