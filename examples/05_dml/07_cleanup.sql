-- SBD1
-- DML 07 | Limpieza de tablas auxiliares

-- Verificar que no existan cambios pendientes antes del DROP

-- Eliminar la tabla de ejemplo
DROP TABLE dispositivo_dml;


-- Verificar las tablas existentes
SELECT table_name FROM user_tables ORDER BY table_name;


-- Verificar que los datos de TechStore permanecen
SELECT * FROM categoria ORDER BY id_categoria;
SELECT * FROM producto ORDER BY id_producto;
SELECT * FROM pedido ORDER BY id_pedido;
SELECT * FROM detalle_pedido ORDER BY id_pedido, id_producto;