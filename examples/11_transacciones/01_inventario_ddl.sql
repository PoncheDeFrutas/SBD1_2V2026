-- SBD1
-- Transacciones 01 | Inventario de TechStore GT
-- Requisito: examples/01_modelado/tetchStore.ddl
-- Ejecutar una sola vez.

CREATE TABLE inventario (
    id_producto VARCHAR2(10 CHAR),
    stock NUMBER(10) DEFAULT 0 NOT NULL,
    CONSTRAINT pk_inventario PRIMARY KEY (id_producto),
    CONSTRAINT fk_inventario_producto FOREIGN KEY (id_producto)
        REFERENCES producto(id_producto),
    CONSTRAINT ck_inventario_stock CHECK (stock >= 0)
);
