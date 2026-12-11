-- SBD1
-- Importación 02 | Diagnóstico de datos

-- Resultado esperado: 13 filas
SELECT COUNT(*) AS total FROM stg_ventas;


-- Caso 1: Detectar detalles repetidos
SELECT id_pedido, id_producto, COUNT(*) AS repeticiones
FROM stg_ventas
GROUP BY id_pedido, id_producto
HAVING COUNT(*) > 1;


-- Caso 2: Detectar diferencias de formato
SELECT id_cliente, correo, nombre_categoria
FROM stg_ventas
WHERE id_cliente <> UPPER(TRIM(id_cliente))
    OR correo <> LOWER(TRIM(correo))
    OR nombre_categoria <> TRIM(nombre_categoria);


-- Caso 3: Detectar cantidades y precios inválidos
ALTER SESSION SET NLS_NUMERIC_CHARACTERS = '.,';

SELECT id_pedido, id_producto, cantidad, precio_venta
FROM stg_ventas
WHERE TO_NUMBER(cantidad) <= 0
    OR TO_NUMBER(precio_venta) <= 0
    OR cantidad IS NULL
    OR precio_venta IS NULL;
