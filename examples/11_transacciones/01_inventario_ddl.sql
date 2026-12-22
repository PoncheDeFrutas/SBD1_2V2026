-- SBD1
-- Transacciones 01 | Inventario de TechStore GT
-- Solo si existe el modelo actualizado SIN INVENTARIO.
-- Si ya ejecutaste el DDL de siete tablas, omitir este archivo.

CREATE TABLE inventario (
    id_producto VARCHAR2(10 CHAR),
    stock NUMBER(10) DEFAULT 0 NOT NULL,
    CONSTRAINT pk_inventario PRIMARY KEY (id_producto),
    CONSTRAINT fk_inventario_producto FOREIGN KEY (id_producto)
        REFERENCES producto(id_producto),
    CONSTRAINT ck_inventario_stock CHECK (stock >= 0)
);
