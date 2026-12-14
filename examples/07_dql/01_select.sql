-- SBD1
-- DQL 01 | Consultar registros

-- Consultar los registros importados de TechStore
SELECT * FROM cliente ORDER BY id_cliente;
SELECT * FROM cliente_telefono ORDER BY cliente_id_cliente, telefono;
SELECT * FROM categoria ORDER BY id_categoria;
SELECT * FROM producto ORDER BY id_producto;
SELECT * FROM pedido ORDER BY id_pedido;
SELECT * FROM detalle_pedido ORDER BY pedido_id_pedido, producto_id_producto;


-- Proyección: consultar solamente los nombres de productos
SELECT nombre FROM producto;

-- Consultar el identificador y nombre de los productos
SELECT id_producto, nombre FROM producto;

-- Selección: consultar los productos de una categoría
-- Resultado esperado: 2 filas
SELECT * FROM producto WHERE categoria_id_categoria = 'CAT01';

-- Combinar selección y proyección
SELECT nombre FROM producto WHERE categoria_id_categoria = 'CAT01';

-- Consultar una categoría que no existe
-- Resultado esperado: 0 filas
SELECT * FROM producto WHERE categoria_id_categoria = 'CAT99';


-- Cambiar el encabezado del resultado utilizando AS
SELECT id_producto AS codigo, nombre AS producto
FROM producto;


-- Consultar las categorías presentes en el catálogo
-- Resultado esperado: 6 filas
SELECT categoria_id_categoria FROM producto;

-- Eliminar valores repetidos
-- Resultado esperado: 3 filas
SELECT DISTINCT categoria_id_categoria FROM producto;

-- DISTINCT considera la combinación de columnas
-- Resultado esperado: 6 filas
SELECT DISTINCT id_producto, categoria_id_categoria FROM producto;
