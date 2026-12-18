-- SBD1
-- Agregaciones | Consultas integradoras (opcionales, después de los ejemplos básicos)

-- 1. Obtener las unidades e importe por categoría, incluyendo categorías sin ventas.
SELECT c.id_categoria, c.nombre, NVL(SUM(d.cantidad),0) AS unidades,
       NVL(SUM(d.cantidad * d.precio_venta),0) AS importe
FROM categoria c LEFT JOIN producto p ON p.categoria_id_categoria = c.id_categoria
LEFT JOIN detalle_pedido d ON d.producto_id_producto = p.id_producto
WHERE c.id_categoria IN ('CAT11','CAT12','CAT13','CAT14')
GROUP BY c.id_categoria,c.nombre ORDER BY c.id_categoria;

-- 2. Clientes con dos o más pedidos: CLI11 y CLI12.
SELECT c.id_cliente,c.nombre,COUNT(pe.id_pedido) AS pedidos
FROM cliente c JOIN pedido pe ON pe.cliente_id_cliente = c.id_cliente
WHERE c.id_cliente IN ('CLI11','CLI12','CLI13','CLI14','CLI15')
GROUP BY c.id_cliente,c.nombre HAVING COUNT(pe.id_pedido) >= 2;

-- 3. Pedidos sin detalle: PED16.
SELECT pe.id_pedido FROM pedido pe WHERE pe.id_pedido IN ('PED11','PED12','PED13','PED14','PED15','PED16')
AND NOT EXISTS (SELECT 1 FROM detalle_pedido d WHERE d.pedido_id_pedido = pe.id_pedido);

-- 4. Pedidos con unidades superiores al promedio de pedidos con detalle.
-- Resultado: PED12 y PED13.
SELECT pedido_id_pedido, unidades FROM v_unidades_pedido_demo
WHERE unidades > (SELECT AVG(unidades) FROM v_unidades_pedido_demo)
ORDER BY pedido_id_pedido;

-- 5. Productos comprados tanto en PED11 como en PED13: PRO11.
SELECT producto_id_producto FROM detalle_pedido WHERE pedido_id_pedido = 'PED11'
INTERSECT
SELECT producto_id_producto FROM detalle_pedido WHERE pedido_id_pedido = 'PED13';
