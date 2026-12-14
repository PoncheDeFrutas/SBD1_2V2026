-- SBD1
-- Funciones 03 | Expresiones y funciones numéricas

-- Calcular el subtotal de cada detalle
SELECT pedido_id_pedido, producto_id_producto, cantidad, precio_venta,
       cantidad * precio_venta AS subtotal
FROM detalle_pedido;


-- ROUND y TRUNC: comparar el redondeo y truncamiento
SELECT ROUND(12.678, 2) AS redondeado,
       TRUNC(12.678, 2) AS truncado
FROM dual;

-- Comparar el redondeo del precio a quetzales enteros
-- PRO02 de PED01: 125.50 -> 126 y 125
SELECT pedido_id_pedido, producto_id_producto, precio_venta,
       ROUND(precio_venta, 0) AS redondeado,
       TRUNC(precio_venta, 0) AS truncado
FROM detalle_pedido;


-- ABS: diferencia absoluta respecto a un precio de referencia
SELECT producto_id_producto, precio_venta,
       ABS(precio_venta - 500) AS diferencia
FROM detalle_pedido;

-- MOD: residuo al agrupar unidades en pares
SELECT pedido_id_pedido, producto_id_producto, cantidad,
       MOD(cantidad, 2) AS unidades_sobrantes
FROM detalle_pedido;

-- Detalles con cantidad impar
SELECT * FROM detalle_pedido WHERE MOD(cantidad, 2) = 1;
