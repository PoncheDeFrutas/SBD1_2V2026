-- SBD1
-- Agregaciones | Operaciones de conjuntos

-- Primero consultar ambos conjuntos por separado.
-- A: PRO11, PRO12.
SELECT id_producto
FROM producto
WHERE categoria_id_categoria = 'CAT11';

-- B: PRO11, PRO15.
SELECT producto_id_producto
FROM detalle_pedido
WHERE pedido_id_pedido = 'PED13';

-- 1. UNION: 3 filas.
SELECT id_producto
FROM producto
WHERE categoria_id_categoria = 'CAT11'
UNION
SELECT producto_id_producto
FROM detalle_pedido
WHERE pedido_id_pedido = 'PED13'
ORDER BY 1;

-- 2. UNION ALL: 4 filas.
SELECT id_producto
FROM producto
WHERE categoria_id_categoria = 'CAT11'
UNION ALL
SELECT producto_id_producto
FROM detalle_pedido
WHERE pedido_id_pedido = 'PED13'
ORDER BY 1;

-- 3. INTERSECT: PRO11.
SELECT id_producto
FROM producto
WHERE categoria_id_categoria = 'CAT11'
INTERSECT
SELECT producto_id_producto
FROM detalle_pedido
WHERE pedido_id_pedido = 'PED13'
ORDER BY 1;

-- 4. MINUS: PRO12.
SELECT id_producto
FROM producto
WHERE categoria_id_categoria = 'CAT11'
MINUS
SELECT producto_id_producto
FROM detalle_pedido
WHERE pedido_id_pedido = 'PED13'
ORDER BY 1;

-- 5. MINUS: PRO15.
SELECT producto_id_producto
FROM detalle_pedido
WHERE pedido_id_pedido = 'PED13'
MINUS
SELECT id_producto
FROM producto
WHERE categoria_id_categoria = 'CAT11'
ORDER BY 1;
