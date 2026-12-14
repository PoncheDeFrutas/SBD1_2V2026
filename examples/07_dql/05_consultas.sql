-- SBD1
-- DQL 05 | Consultas y validación

-- Mostrar el identificador y nombre de los productos de CAT01
-- que contienen la letra o, ordenados por nombre.

-- Identificar la tabla y las columnas
SELECT id_producto, nombre FROM producto;

-- Filtrar por categoría
SELECT id_producto, nombre
FROM producto
WHERE categoria_id_categoria = 'CAT01';

-- Agregar la condición sobre el nombre
SELECT id_producto, nombre
FROM producto
WHERE categoria_id_categoria = 'CAT01'
    AND nombre LIKE '%o%';

-- Ordenar los resultados
-- Resultado esperado: PRO02 y PRO01
SELECT id_producto, nombre
FROM producto
WHERE categoria_id_categoria = 'CAT01'
    AND nombre LIKE '%o%'
ORDER BY nombre ASC;


-- Consultar detalles de dos o más unidades con precio entre Q60 y Q150
-- Resultado esperado: 3 filas
SELECT pedido_id_pedido, producto_id_producto, cantidad, precio_venta
FROM detalle_pedido
WHERE cantidad >= 2 AND precio_venta BETWEEN 60 AND 150
ORDER BY precio_venta DESC, pedido_id_pedido, producto_id_producto;


-- Comprobar que existe una categoría
SELECT * FROM categoria WHERE id_categoria = 'CAT01';

-- Comprobar que un identificador está libre
-- Resultado esperado: 0 filas
SELECT * FROM producto WHERE id_producto = 'PRO99';


-- Comprobar la cantidad de registros después de la importación
-- Resultado esperado: 4, 6, 3, 6, 6 y 12 respectivamente
SELECT COUNT(*) AS total_clientes FROM cliente;
SELECT COUNT(*) AS total_telefonos FROM cliente_telefono;
SELECT COUNT(*) AS total_categorias FROM categoria;
SELECT COUNT(*) AS total_productos FROM producto;
SELECT COUNT(*) AS total_pedidos FROM pedido;
SELECT COUNT(*) AS total_detalles FROM detalle_pedido;

-- Comprobar que no existan cantidades o precios inválidos
-- Resultado esperado: 0 filas
SELECT * FROM detalle_pedido WHERE cantidad <= 0 OR precio_venta <= 0;
