-- SBD1
-- Integridad 08 | Diccionario de datos y verificacion final

-- Verificar las restricciones de integridad en las tablas
SELECT table_name, constraint_name, constraint_type, status, validated
FROM user_constraints
WHERE table_name IN ('CLIENTE', 'CLIENTE_TELEFONO', 'CATEGORIA',
                     'PRODUCTO', 'PEDIDO', 'DETALLE_PEDIDO',
                     'DISPOSITIVO_DEMO', 'PERIODO_DEMO')
ORDER BY table_name, constraint_type, constraint_name;


-- Verificar las columnas involucradas en las restricciones de integridad
SELECT table_name, constraint_name, column_name, position
FROM user_cons_columns
WHERE table_name IN ('CLIENTE', 'CLIENTE_TELEFONO', 'CATEGORIA',
                     'PRODUCTO', 'PEDIDO', 'DETALLE_PEDIDO',
                     'DISPOSITIVO_DEMO', 'PERIODO_DEMO')
ORDER BY table_name, constraint_name, position;


--- Verificar las columnas de las tablas
SELECT table_name, column_name, data_type, nullable, data_default
FROM user_tab_columns
WHERE table_name = 'DISPOSITIVO_DEMO'
ORDER BY column_id;

-- Verificar la cantidad de registros en cada tabla
SELECT COUNT(*) AS total_clientes FROM cliente;
SELECT COUNT(*) AS total_telefonos FROM cliente_telefono;
SELECT COUNT(*) AS total_categorias FROM categoria;
SELECT COUNT(*) AS total_productos FROM producto;
SELECT COUNT(*) AS total_pedidos FROM pedido;
SELECT COUNT(*) AS total_detalles FROM detalle_pedido;
SELECT * FROM detalle_pedido ORDER BY id_pedido, id_producto;

-- Verificar que no haya registros con cantidad o precio negativo en detalle_pedido
SELECT * FROM detalle_pedido WHERE cantidad <= 0 OR precio_venta <= 0;