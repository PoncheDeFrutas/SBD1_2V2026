-- SBD1
-- Joins 09 | Limpieza de tablas auxiliares

-- Opcional: ejecutar al finalizar la sesión.
-- Verificar que no existan cambios pendientes antes del DROP.
-- No se eliminan las tablas de TechStore ni sus datos.

DROP TABLE inscritos;
DROP TABLE asistencia;
DROP TABLE inscritos_sede;
DROP TABLE asistencia_sede;
DROP TABLE lineas_revisadas;
DROP TABLE precio_demo;
DROP TABLE rango_precio;
DROP TABLE color_demo;


-- Verificar las tablas existentes
SELECT table_name FROM user_tables ORDER BY table_name;


-- Verificar que los datos originales de TechStore permanecen
SELECT * FROM categoria ORDER BY id_categoria;
SELECT * FROM cliente ORDER BY id_cliente;
SELECT * FROM cliente_telefono ORDER BY cliente_id_cliente, telefono;
SELECT * FROM producto ORDER BY id_producto;
SELECT * FROM pedido ORDER BY id_pedido;
SELECT * FROM detalle_pedido ORDER BY pedido_id_pedido, producto_id_producto;
