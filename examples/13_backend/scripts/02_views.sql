-- SBD1
-- Backend 02 | Vistas

-- Caso 1: Consultar productos directamente
SELECT id_producto, nombre FROM producto;


-- Caso 2: Consultar productos con su categoria e inventario
SELECT p.id_producto, p.nombre AS producto, c.nombre AS categoria, i.stock
FROM producto p
JOIN categoria c ON c.id_categoria = p.id_categoria
JOIN inventario i ON i.id_producto = p.id_producto;


-- Definir la misma consulta como una vista
CREATE OR REPLACE VIEW vw_backend_productos AS
SELECT p.id_producto, p.nombre AS producto, c.nombre AS categoria, i.stock
FROM producto p
JOIN categoria c ON c.id_categoria = p.id_categoria
JOIN inventario i ON i.id_producto = p.id_producto;

-- Consultar la vista y filtrar sus resultados
SELECT * FROM vw_backend_productos;
SELECT * FROM vw_backend_productos WHERE stock > 0;
SELECT * FROM vw_backend_productos WHERE id_producto = 'PRO01';


-- Caso 3: Reutilizar la vista creada en el DDL de modelado
SELECT * FROM vw_pedido_cliente;

-- La columna "producto" fue creada entre comillas en el DDL
SELECT nombre AS cliente, fecha, "producto", cantidad, precio_venta
FROM vw_pedido_cliente;


-- Caso 4: Crear una vista con el total de cada pedido
-- LEFT JOIN incluye los pedidos sin detalles
CREATE OR REPLACE VIEW vw_backend_totales AS
SELECT p.id_pedido, p.fecha, c.nombre AS cliente,
       NVL(SUM(d.cantidad * d.precio_venta), 0) AS total
FROM pedido p
JOIN cliente c ON c.id_cliente = p.id_cliente
LEFT JOIN detalle_pedido d ON d.id_pedido = p.id_pedido
GROUP BY p.id_pedido, p.fecha, c.nombre;

-- Consultar todos los pedidos o solamente los que superan Q500
SELECT * FROM vw_backend_totales ORDER BY id_pedido;
SELECT * FROM vw_backend_totales WHERE total > 500;
