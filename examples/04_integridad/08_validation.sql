-- SBD1
-- Integridad 08 | Diccionario de datos y verificacion final

-- Verificar las restricciones de integridad
SELECT table_name, constraint_name, constraint_type, status, validated
FROM user_constraints
WHERE table_name IN ('CLIENTE', 'CLIENTE_TELEFONO', 'CATEGORIA',
                     'PRODUCTO', 'PEDIDO', 'DETALLE_PEDIDO',
                     'DISPOSITIVO_DEMO', 'PERIODO_DEMO')
ORDER BY table_name, constraint_type, constraint_name;


-- Verificar las columnas involucradas en las restricciones
SELECT table_name, constraint_name, column_name, position
FROM user_cons_columns
WHERE table_name IN ('CLIENTE', 'CLIENTE_TELEFONO', 'CATEGORIA',
                     'PRODUCTO', 'PEDIDO', 'DETALLE_PEDIDO',
                     'DISPOSITIVO_DEMO', 'PERIODO_DEMO')
ORDER BY table_name, constraint_name, position;


-- Verificar los tipos de datos, NULL y DEFAULT
SELECT table_name, column_name, data_type, nullable, data_default
FROM user_tab_columns
WHERE table_name = 'DISPOSITIVO_DEMO'
ORDER BY column_id;


-- Verificar la nueva restriccion de TechStore
-- Resultado esperado: ENABLED y VALIDATED
SELECT constraint_name, status, validated
FROM user_constraints
WHERE table_name = 'DETALLE_PEDIDO'
    AND constraint_name = 'CK_DETALLE_PRECIO';


-- Resultado esperado: 2 clientes
SELECT COUNT(*) AS total_clientes FROM cliente;

-- Resultado esperado: 3 telefonos
SELECT COUNT(*) AS total_telefonos FROM cliente_telefono;

-- Resultado esperado: 2 categorias
SELECT COUNT(*) AS total_categorias FROM categoria;

-- Resultado esperado: 3 productos
SELECT COUNT(*) AS total_productos FROM producto;

-- Resultado esperado: 2 pedidos
SELECT COUNT(*) AS total_pedidos FROM pedido;

-- Resultado esperado: 4 detalles
SELECT COUNT(*) AS total_detalles FROM detalle_pedido;


-- Verificar los detalles originales
SELECT * FROM detalle_pedido
ORDER BY id_pedido, id_producto;


-- Verificar cantidades y precios invalidos
-- Resultado esperado: 0 filas
SELECT * FROM detalle_pedido
WHERE cantidad <= 0 OR precio_venta <= 0;