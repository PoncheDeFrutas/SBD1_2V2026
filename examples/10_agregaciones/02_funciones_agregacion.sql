-- SBD1
-- Agregaciones | Funciones de agregación

-- 1. Mostrar los detalles.
SELECT * FROM detalle_pedido;

-- 2. Contar las líneas. Resultado: 10.
SELECT COUNT(*) FROM detalle_pedido;

-- 3. Mostrar las cantidades.
SELECT cantidad FROM detalle_pedido;

-- 4. Sumar las unidades. Resultado: 20.
SELECT SUM(cantidad) FROM detalle_pedido;

-- 5. Obtener el promedio. Resultado: 2.
SELECT AVG(cantidad) FROM detalle_pedido;

-- 6. Obtener los extremos. Resultados: 1 y 4.
SELECT MIN(cantidad) FROM detalle_pedido;
SELECT MAX(cantidad) FROM detalle_pedido;

-- 7. Combinar dos funciones.
SELECT COUNT(*) AS lineas, SUM(cantidad) AS unidades FROM detalle_pedido;

-- 8. Mostrar los pedidos sin repetirlos.
SELECT pedido_id_pedido FROM detalle_pedido;
SELECT DISTINCT pedido_id_pedido FROM detalle_pedido;
SELECT COUNT(DISTINCT pedido_id_pedido) FROM detalle_pedido;

-- 9. Contar y sumar únicamente PED11. Resultados: 2 y 3.
SELECT COUNT(*) FROM detalle_pedido WHERE pedido_id_pedido = 'PED11';
SELECT SUM(cantidad) FROM detalle_pedido WHERE pedido_id_pedido = 'PED11';

-- 10. Calcular el importe de cada línea y luego el total. Q2325.
SELECT cantidad * precio_venta FROM detalle_pedido;
SELECT SUM(cantidad * precio_venta) FROM detalle_pedido;

-- 11. Primera y última fecha.
SELECT MIN(fecha), MAX(fecha) FROM pedido;
