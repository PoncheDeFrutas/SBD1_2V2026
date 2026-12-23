-- Generado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   en:        2026-12-23 11:50:42 CST
--   sitio:      Oracle Database 11g
--   tipo:      Oracle Database 11g



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE CATEGORIA 
    ( 
     id_categoria VARCHAR2 (10 CHAR)  NOT NULL , 
     nombre       VARCHAR2 (100 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE CATEGORIA 
    ADD CONSTRAINT CATEGORIA_PK PRIMARY KEY ( id_categoria ) ;

CREATE TABLE CLIENTE 
    ( 
     id_cliente VARCHAR2 (10 CHAR)  NOT NULL , 
     nombre     VARCHAR2 (100 CHAR)  NOT NULL , 
     correo     VARCHAR2 (150 CHAR)  NOT NULL , 
     calle      VARCHAR2 (150 CHAR)  NOT NULL , 
     zona       VARCHAR2 (20 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE CLIENTE 
    ADD CONSTRAINT CLIENTE_PK PRIMARY KEY ( id_cliente ) ;

ALTER TABLE CLIENTE 
    ADD CONSTRAINT CLIENTE_correo_UN UNIQUE ( correo ) ;

CREATE TABLE CLIENTE_TELEFONO 
    ( 
     telefono   VARCHAR2 (25 CHAR)  NOT NULL , 
     id_cliente VARCHAR2 (10 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE CLIENTE_TELEFONO 
    ADD CONSTRAINT CLIENTE_TELEFONO_PK PRIMARY KEY ( telefono, id_cliente ) ;

CREATE TABLE DETALLE_PEDIDO 
    ( 
     cantidad     NUMBER (10)  NOT NULL , 
     precio_venta NUMBER (10,2)  NOT NULL , 
     id_pedido    VARCHAR2 (10 CHAR)  NOT NULL , 
     id_producto  VARCHAR2 (10 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE DETALLE_PEDIDO 
    ADD CONSTRAINT ck_cantidad_detalle_pedido 
    CHECK (cantidad > 0  OR cantidad BETWEEN 0 AND 999) 
;

ALTER TABLE DETALLE_PEDIDO 
    ADD CONSTRAINT ck_precio_detalle_pedido 
    CHECK (precio_venta > 0) 
;

ALTER TABLE DETALLE_PEDIDO 
    ADD CONSTRAINT DETALLE_PEDIDO_PK PRIMARY KEY ( id_pedido, id_producto ) ;

CREATE TABLE inventario 
    ( 
     stock       NUMBER (10)  NOT NULL , 
     id_producto VARCHAR2 (10 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE inventario 
    ADD 
    CHECK (stock > 0) 
;

ALTER TABLE inventario 
    ADD CONSTRAINT inventario_PK PRIMARY KEY ( id_producto ) ;

CREATE TABLE PEDIDO 
    ( 
     id_pedido  VARCHAR2 (10 CHAR)  NOT NULL , 
     fecha      DATE  NOT NULL , 
     id_cliente VARCHAR2 (10 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE PEDIDO 
    ADD CONSTRAINT PEDIDO_PK PRIMARY KEY ( id_pedido ) ;

CREATE TABLE PRODUCTO 
    ( 
     id_producto  VARCHAR2 (10 CHAR)  NOT NULL , 
     nombre       VARCHAR2 (100 CHAR)  NOT NULL , 
     id_categoria VARCHAR2 (10 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE PRODUCTO 
    ADD CONSTRAINT PRODUCTO_PK PRIMARY KEY ( id_producto ) ;

ALTER TABLE CLIENTE_TELEFONO 
    ADD CONSTRAINT CLIENTE_TELEFONO_CLIENTE_FK FOREIGN KEY 
    ( 
     id_cliente
    ) 
    REFERENCES CLIENTE 
    ( 
     id_cliente
    ) 
;

ALTER TABLE DETALLE_PEDIDO 
    ADD CONSTRAINT DETALLE_PEDIDO_PEDIDO_FK FOREIGN KEY 
    ( 
     id_pedido
    ) 
    REFERENCES PEDIDO 
    ( 
     id_pedido
    ) 
;

ALTER TABLE DETALLE_PEDIDO 
    ADD CONSTRAINT DETALLE_PEDIDO_PRODUCTO_FK FOREIGN KEY 
    ( 
     id_producto
    ) 
    REFERENCES PRODUCTO 
    ( 
     id_producto
    ) 
;

ALTER TABLE inventario 
    ADD CONSTRAINT inventario_PRODUCTO_FK FOREIGN KEY 
    ( 
     id_producto
    ) 
    REFERENCES PRODUCTO 
    ( 
     id_producto
    ) 
;

ALTER TABLE PEDIDO 
    ADD CONSTRAINT PEDIDO_CLIENTE_FK FOREIGN KEY 
    ( 
     id_cliente
    ) 
    REFERENCES CLIENTE 
    ( 
     id_cliente
    ) 
;

ALTER TABLE PRODUCTO 
    ADD CONSTRAINT PRODUCTO_CATEGORIA_FK FOREIGN KEY 
    ( 
     id_categoria
    ) 
    REFERENCES CATEGORIA 
    ( 
     id_categoria
    ) 
;

CREATE OR REPLACE VIEW VW_PEDIDO_CLIENTE  AS
SELECT CLIENTE.nombre,
  PEDIDO.fecha,
  DETALLE_PEDIDO.cantidad,
  DETALLE_PEDIDO.precio_venta,
  PRODUCTO.nombre AS "producto"
FROM CLIENTE
  INNER JOIN PEDIDO ON CLIENTE.id_cliente = PEDIDO.id_cliente
  INNER JOIN DETALLE_PEDIDO ON PEDIDO.id_pedido = DETALLE_PEDIDO.id_pedido
  INNER JOIN PRODUCTO ON DETALLE_PEDIDO.id_producto = PRODUCTO.id_producto 
;



-- Informe de Resumen de Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                             7
-- CREATE INDEX                             0
-- ALTER TABLE                             17
-- CREATE VIEW                              1
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
