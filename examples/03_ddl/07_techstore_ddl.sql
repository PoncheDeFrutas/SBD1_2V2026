-- SBD1
-- DDL 07 | Creación de Tablas para TechStore

CREATE TABLE cliente (
    id_cliente VARCHAR2(10 CHAR),
    nombre_cliente VARCHAR2(100 CHAR) NOT NULL,
    correo VARCHAR2(150 CHAR) NOT NULL,
    calle VARCHAR2(150 CHAR) NOT NULL,
    zona VARCHAR2(20 CHAR) NOT NULL,
    CONSTRAINT pk_cliente PRIMARY KEY (id_cliente)
);

CREATE TABLE categoria (
    id_categoria VARCHAR2(10 CHAR),
    nombre_categoria VARCHAR2(100 CHAR) NOT NULL,
    CONSTRAINT pk_categoria PRIMARY KEY (id_categoria)
);

CREATE TABLE cliente_telefono (
    id_cliente VARCHAR2(10 CHAR),
    telefono VARCHAR2(25 CHAR),
    CONSTRAINT pk_cliente_telefono PRIMARY KEY (id_cliente, telefono),
    CONSTRAINT fk_telefono_cliente FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente)
);

CREATE TABLE pedido (
    id_pedido VARCHAR2(10 CHAR),
    fecha DATE NOT NULL,
    id_cliente VARCHAR2(10 CHAR) NOT NULL,
    CONSTRAINT pk_pedido PRIMARY KEY (id_pedido),
    CONSTRAINT fk_pedido_cliente FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente)
);

CREATE TABLE producto (
    id_producto VARCHAR2(10 CHAR),
    nombre_producto VARCHAR2(100 CHAR) NOT NULL,
    id_categoria VARCHAR2(10 CHAR) NOT NULL,
    CONSTRAINT pk_producto PRIMARY KEY (id_producto),
    CONSTRAINT fk_producto_categoria FOREIGN KEY (id_categoria)
        REFERENCES categoria(id_categoria)
);

CREATE TABLE detalle_pedido (
    id_pedido VARCHAR2(10 CHAR),
    id_producto VARCHAR2(10 CHAR),
    cantidad NUMBER(6,0) NOT NULL,
    precio_venta NUMBER(10,2) NOT NULL,
    CONSTRAINT pk_detalle_pedido PRIMARY KEY (id_pedido, id_producto),
    CONSTRAINT fk_detalle_pedido FOREIGN KEY (id_pedido)
        REFERENCES pedido(id_pedido),
    CONSTRAINT fk_detalle_producto FOREIGN KEY (id_producto)
        REFERENCES producto(id_producto),
    CONSTRAINT ck_detalle_cantidad CHECK (cantidad > 0)
);