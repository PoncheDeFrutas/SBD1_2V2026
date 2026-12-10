-- SBD1
-- DML 06 | Validación de registros

-- Consultar los registros de TechStore
SELECT * FROM cliente ORDER BY id_cliente;
SELECT * FROM cliente_telefono ORDER BY id_cliente, telefono;
SELECT * FROM categoria ORDER BY id_categoria;
SELECT * FROM producto ORDER BY id_producto;
SELECT * FROM pedido ORDER BY id_pedido;
SELECT * FROM detalle_pedido ORDER BY id_pedido, id_producto;


-- Comprobar la cantidad de registros

-- Resultado esperado: 2
SELECT COUNT(*) AS total_clientes FROM cliente;

-- Resultado esperado: 3
SELECT COUNT(*) AS total_telefonos FROM cliente_telefono;

-- Resultado esperado: 3
SELECT COUNT(*) AS total_categorias FROM categoria;

-- Resultado esperado: 3
SELECT COUNT(*) AS total_productos FROM producto;

-- Resultado esperado: 3
SELECT COUNT(*) AS total_pedidos FROM pedido;

-- Resultado esperado: 5
SELECT COUNT(*) AS total_detalles FROM detalle_pedido;


-- Verificar los registros nuevos
SELECT * FROM categoria WHERE id_categoria = 'CAT-03';
SELECT * FROM pedido WHERE id_pedido = 'P-003';
SELECT * FROM detalle_pedido WHERE id_pedido = 'P-003';


-- Verificar el registro modificado
SELECT * FROM producto WHERE id_producto = 'PR-01';


-- Verificar el registro eliminado
-- Resultado esperado: 0 filas
SELECT * FROM producto WHERE id_producto = 'PR-04';


-- Verificar que no existan cantidades o precios inválidos
-- Resultado esperado: 0 filas
SELECT * FROM detalle_pedido
WHERE cantidad <= 0 OR precio_venta <= 0;


-- Verificar las restricciones de TechStore
SELECT table_name, constraint_name, constraint_type, status, validated
FROM user_constraints
WHERE table_name IN ('CLIENTE', 'CLIENTE_TELEFONO', 'CATEGORIA',
                     'PRODUCTO', 'PEDIDO', 'DETALLE_PEDIDO')
ORDER BY table_name, constraint_name;


-- Verificar los registros de la tabla auxiliar
SELECT * FROM dispositivo_dml ORDER BY id_dispositivo;