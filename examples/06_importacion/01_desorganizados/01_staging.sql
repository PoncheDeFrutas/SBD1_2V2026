-- SBD1
-- Importación 01 | Tabla intermedia

-- Tabla intermedia
CREATE TABLE stg_ventas (
    id_pedido VARCHAR2(250 CHAR),
    fecha VARCHAR2(250 CHAR),
    id_cliente VARCHAR2(250 CHAR),
    nombre_cliente VARCHAR2(250 CHAR),
    correo VARCHAR2(250 CHAR),
    calle VARCHAR2(250 CHAR),
    zona VARCHAR2(250 CHAR),
    telefono_1 VARCHAR2(250 CHAR),
    telefono_2 VARCHAR2(250 CHAR),
    id_producto VARCHAR2(250 CHAR),
    nombre_producto VARCHAR2(250 CHAR),
    id_categoria VARCHAR2(250 CHAR),
    nombre_categoria VARCHAR2(250 CHAR),
    cantidad VARCHAR2(250 CHAR),
    precio_venta VARCHAR2(250 CHAR)
);


-- Importar ventas_desorganizadas.csv
SELECT * FROM stg_ventas;