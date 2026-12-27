-- SBD1
-- Backend 03 | Funciones almacenadas
-- Requiere tener permiso para CREATE PROCEDURE.

-- Caso 1: Calcular el total de un pedido directamente
SELECT NVL(SUM(cantidad * precio_venta), 0) AS total
FROM detalle_pedido
WHERE id_pedido = 'PED01';


-- Definir el calculo dentro de Oracle
CREATE OR REPLACE FUNCTION fn_backend_total_pedido (
    p_id_pedido IN VARCHAR2
)
RETURN NUMBER
AS
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(cantidad * precio_venta), 0)
    INTO v_total
    FROM detalle_pedido
    WHERE id_pedido = p_id_pedido;

    RETURN v_total;
END;


-- Resultado esperado: 850
SELECT fn_backend_total_pedido('PED01') AS total FROM dual;

-- Pedido sin detalles: 0
SELECT fn_backend_total_pedido('PED07') AS total FROM dual;

-- Un pedido inexistente tambien devuelve 0, hay que verificar su existencia aparte


-- Caso 2: Consultar las existencias de un producto
CREATE OR REPLACE FUNCTION fn_backend_stock (
    p_id_producto IN VARCHAR2
)
RETURN NUMBER
AS
    v_stock NUMBER;
BEGIN
    SELECT stock INTO v_stock
    FROM inventario
    WHERE id_producto = p_id_producto;

    RETURN v_stock;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;
END;


-- Resultado esperado: 10
SELECT fn_backend_stock('PRO01') AS stock FROM dual;

-- Producto agotado: 0
SELECT fn_backend_stock('PRO08') AS stock FROM dual;

-- Producto inexistente o sin inventario: NULL
SELECT fn_backend_stock('PRO99') AS stock FROM dual;
