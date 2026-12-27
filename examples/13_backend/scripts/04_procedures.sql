-- SBD1
-- Backend 04 | Procedimientos almacenados

-- Caso 1: Registrar una categoria
CREATE OR REPLACE PROCEDURE sp_backend_categoria (
    p_id IN VARCHAR2,
    p_nombre IN VARCHAR2
)
AS
BEGIN
    INSERT INTO categoria (id_categoria, nombre)
        VALUES (p_id, p_nombre);
END;

-- Caso 2: Registrar un pedido con un producto
CREATE OR REPLACE PROCEDURE sp_backend_venta (
    p_id_pedido IN VARCHAR2,
    p_id_cliente IN VARCHAR2,
    p_id_producto IN VARCHAR2,
    p_cantidad IN NUMBER,
    p_precio IN NUMBER
)
AS
BEGIN
    INSERT INTO pedido (id_pedido, fecha, id_cliente)
        VALUES (p_id_pedido, SYSDATE, p_id_cliente);

    INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
        VALUES (p_id_pedido, p_id_producto, p_cantidad, p_precio);
END;
