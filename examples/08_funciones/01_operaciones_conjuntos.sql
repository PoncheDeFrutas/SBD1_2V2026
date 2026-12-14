-- SBD1
-- Funciones 01 | Operaciones de conjuntos

-- Conjunto A: identificadores de productos de CAT01
-- PRO01, PRO02
SELECT id_producto FROM producto WHERE categoria_id_categoria = 'CAT01';

-- Conjunto B: identificadores de productos vendidos en PED03
-- PRO02, PRO05
SELECT producto_id_producto FROM detalle_pedido WHERE pedido_id_pedido = 'PED03';


-- UNION: identificadores que pertenecen a A o B, sin duplicados
-- Resultado esperado: PRO01, PRO02, PRO05
SELECT id_producto FROM producto WHERE categoria_id_categoria = 'CAT01'
UNION
SELECT producto_id_producto FROM detalle_pedido WHERE pedido_id_pedido = 'PED03'
ORDER BY id_producto;

-- INTERSECT: identificadores que pertenecen a ambos conjuntos
-- Resultado esperado: PRO02
SELECT id_producto FROM producto WHERE categoria_id_categoria = 'CAT01'
INTERSECT
SELECT producto_id_producto FROM detalle_pedido WHERE pedido_id_pedido = 'PED03'
ORDER BY id_producto;

-- MINUS: identificadores de A que no pertenecen a B
-- Resultado esperado: PRO01
SELECT id_producto FROM producto WHERE categoria_id_categoria = 'CAT01'
MINUS
SELECT producto_id_producto FROM detalle_pedido WHERE pedido_id_pedido = 'PED03'
ORDER BY id_producto;

-- MINUS: identificadores de B que no pertenecen a A
-- Resultado esperado: PRO05
SELECT producto_id_producto FROM detalle_pedido WHERE pedido_id_pedido = 'PED03'
MINUS
SELECT id_producto FROM producto WHERE categoria_id_categoria = 'CAT01'
ORDER BY producto_id_producto;
