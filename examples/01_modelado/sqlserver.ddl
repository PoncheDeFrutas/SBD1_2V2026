-- Generado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   en:        2026-12-23 11:50:27 CST
--   sitio:      SQL Server 2012
--   tipo:      SQL Server 2012



CREATE TABLE CATEGORIA 
    (
     id_categoria VARCHAR (10) NOT NULL , 
     nombre VARCHAR (100) NOT NULL 
    )
GO

ALTER TABLE CATEGORIA ADD CONSTRAINT CATEGORIA_PK PRIMARY KEY CLUSTERED (id_categoria)
     WITH (
     ALLOW_PAGE_LOCKS = ON , 
     ALLOW_ROW_LOCKS = ON )
GO

CREATE TABLE CLIENTE 
    (
     id_cliente VARCHAR (10) NOT NULL , 
     nombre VARCHAR (100) NOT NULL , 
     correo VARCHAR (150) NOT NULL , 
     calle VARCHAR (150) NOT NULL , 
     zona VARCHAR (20) NOT NULL 
    )
GO

ALTER TABLE CLIENTE ADD CONSTRAINT CLIENTE_PK PRIMARY KEY CLUSTERED (id_cliente)
     WITH (
     ALLOW_PAGE_LOCKS = ON , 
     ALLOW_ROW_LOCKS = ON )
GO
ALTER TABLE CLIENTE ADD CONSTRAINT CLIENTE_correo_UN UNIQUE NONCLUSTERED (correo)
GO

CREATE TABLE CLIENTE_TELEFONO 
    (
     telefono VARCHAR (25) NOT NULL , 
     id_cliente VARCHAR (10) NOT NULL 
    )
GO

ALTER TABLE CLIENTE_TELEFONO ADD CONSTRAINT CLIENTE_TELEFONO_PK PRIMARY KEY CLUSTERED (telefono, id_cliente)
     WITH (
     ALLOW_PAGE_LOCKS = ON , 
     ALLOW_ROW_LOCKS = ON )
GO

CREATE TABLE DETALLE_PEDIDO 
    (
     cantidad NUMERIC (10) NOT NULL , 
     precio_venta NUMERIC (10,2) NOT NULL , 
     id_pedido VARCHAR (10) NOT NULL , 
     id_producto VARCHAR (10) NOT NULL 
    )
GO 


ALTER TABLE DETALLE_PEDIDO 
    ADD CONSTRAINT ck_cantidad_detalle_pedido 
    CHECK ( cantidad > 0 OR cantidad BETWEEN 0 AND 999 ) 
GO


ALTER TABLE DETALLE_PEDIDO 
    ADD CONSTRAINT ck_precio_detalle_pedido 
    CHECK ( precio_venta > 0 ) 
GO

ALTER TABLE DETALLE_PEDIDO ADD CONSTRAINT DETALLE_PEDIDO_PK PRIMARY KEY CLUSTERED (id_pedido, id_producto)
     WITH (
     ALLOW_PAGE_LOCKS = ON , 
     ALLOW_ROW_LOCKS = ON )
GO

CREATE TABLE inventario 
    (
     stock NUMERIC (10) NOT NULL , 
     id_producto VARCHAR (10) NOT NULL 
    )
GO 


ALTER TABLE inventario 
    ADD 
    CHECK ( stock > 0 ) 
GO

ALTER TABLE inventario ADD CONSTRAINT inventario_PK PRIMARY KEY CLUSTERED (id_producto)
     WITH (
     ALLOW_PAGE_LOCKS = ON , 
     ALLOW_ROW_LOCKS = ON )
GO

CREATE TABLE PEDIDO 
    (
     id_pedido VARCHAR (10) NOT NULL , 
     fecha DATETIME NOT NULL , 
     id_cliente VARCHAR (10) NOT NULL 
    )
GO

ALTER TABLE PEDIDO ADD CONSTRAINT PEDIDO_PK PRIMARY KEY CLUSTERED (id_pedido)
     WITH (
     ALLOW_PAGE_LOCKS = ON , 
     ALLOW_ROW_LOCKS = ON )
GO

CREATE TABLE PRODUCTO 
    (
     id_producto VARCHAR (10) NOT NULL , 
     nombre VARCHAR (100) NOT NULL , 
     id_categoria VARCHAR (10) NOT NULL 
    )
GO

ALTER TABLE PRODUCTO ADD CONSTRAINT PRODUCTO_PK PRIMARY KEY CLUSTERED (id_producto)
     WITH (
     ALLOW_PAGE_LOCKS = ON , 
     ALLOW_ROW_LOCKS = ON )
GO

ALTER TABLE CLIENTE_TELEFONO 
    ADD CONSTRAINT CLIENTE_TELEFONO_CLIENTE_FK FOREIGN KEY 
    ( 
     id_cliente
    ) 
    REFERENCES CLIENTE 
    ( 
     id_cliente 
    ) 
    ON DELETE NO ACTION 
    ON UPDATE NO ACTION 
GO

ALTER TABLE DETALLE_PEDIDO 
    ADD CONSTRAINT DETALLE_PEDIDO_PEDIDO_FK FOREIGN KEY 
    ( 
     id_pedido
    ) 
    REFERENCES PEDIDO 
    ( 
     id_pedido 
    ) 
    ON DELETE NO ACTION 
    ON UPDATE NO ACTION 
GO

ALTER TABLE DETALLE_PEDIDO 
    ADD CONSTRAINT DETALLE_PEDIDO_PRODUCTO_FK FOREIGN KEY 
    ( 
     id_producto
    ) 
    REFERENCES PRODUCTO 
    ( 
     id_producto 
    ) 
    ON DELETE NO ACTION 
    ON UPDATE NO ACTION 
GO

ALTER TABLE inventario 
    ADD CONSTRAINT inventario_PRODUCTO_FK FOREIGN KEY 
    ( 
     id_producto
    ) 
    REFERENCES PRODUCTO 
    ( 
     id_producto 
    ) 
    ON DELETE NO ACTION 
    ON UPDATE NO ACTION 
GO

ALTER TABLE PEDIDO 
    ADD CONSTRAINT PEDIDO_CLIENTE_FK FOREIGN KEY 
    ( 
     id_cliente
    ) 
    REFERENCES CLIENTE 
    ( 
     id_cliente 
    ) 
    ON DELETE NO ACTION 
    ON UPDATE NO ACTION 
GO

ALTER TABLE PRODUCTO 
    ADD CONSTRAINT PRODUCTO_CATEGORIA_FK FOREIGN KEY 
    ( 
     id_categoria
    ) 
    REFERENCES CATEGORIA 
    ( 
     id_categoria 
    ) 
    ON DELETE NO ACTION 
    ON UPDATE NO ACTION 
GO

CREATE VIEW VW_PEDIDO_CLIENTE  AS
SELECT CLIENTE.nombre,
  PEDIDO.fecha,
  DETALLE_PEDIDO.cantidad,
  DETALLE_PEDIDO.precio_venta,
  PRODUCTO.nombre AS "producto"
FROM CLIENTE
  INNER JOIN PEDIDO ON CLIENTE.id_cliente = PEDIDO.id_cliente
  INNER JOIN DETALLE_PEDIDO ON PEDIDO.id_pedido = DETALLE_PEDIDO.id_pedido
  INNER JOIN PRODUCTO ON DETALLE_PEDIDO.id_producto = PRODUCTO.id_producto 
GO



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
-- CREATE DATABASE                          0
-- CREATE DEFAULT                           0
-- CREATE INDEX ON VIEW                     0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE ROLE                              0
-- CREATE RULE                              0
-- CREATE SCHEMA                            0
-- CREATE SEQUENCE                          0
-- CREATE PARTITION FUNCTION                0
-- CREATE PARTITION SCHEME                  0
-- 
-- DROP DATABASE                            0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
