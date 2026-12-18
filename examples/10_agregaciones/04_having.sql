-- SBD1
-- Agregaciones | WHERE y HAVING

-- 1. Mostrar las cantidades mayores o iguales a 2.
SELECT * FROM detalle_pedido WHERE cantidad >= 2;

-- 2. Sumar todas las unidades por pedido.
SELECT pedido_id_pedido, SUM(cantidad)
FROM detalle_pedido
GROUP BY pedido_id_pedido;

-- 3. WHERE: filtrar detalles antes de sumar.
SELECT pedido_id_pedido, SUM(cantidad)
FROM detalle_pedido
WHERE cantidad >= 2
GROUP BY pedido_id_pedido;

-- 4. HAVING: filtrar pedidos después de sumar. PED12, PED13, PED15.
SELECT pedido_id_pedido, SUM(cantidad)
FROM detalle_pedido
GROUP BY pedido_id_pedido
HAVING SUM(cantidad) >= 4;

-- 5. Combinar ambos filtros. PED12, PED13, PED15.
SELECT pedido_id_pedido, SUM(cantidad)
FROM detalle_pedido
WHERE cantidad >= 2
GROUP BY pedido_id_pedido
HAVING SUM(cantidad) >= 3;
