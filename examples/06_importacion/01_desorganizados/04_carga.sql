-- SBD1
-- Importación 04 | Carga de datos

-- Configurar el separador decimal
ALTER SESSION SET NLS_NUMERIC_CHARACTERS = '.,';


-- Insertar categorías
INSERT INTO categoria (id_categoria, nombre)
SELECT DISTINCT id_categoria, nombre_categoria
FROM stg_ventas;


-- Insertar clientes
INSERT INTO cliente (id_cliente, nombre, correo, calle, zona)
SELECT DISTINCT id_cliente, nombre_cliente, correo, calle, zona
FROM stg_ventas;


-- Insertar teléfonos
INSERT INTO cliente_telefono (telefono, cliente_id_cliente)
SELECT telefono_1, id_cliente
FROM stg_ventas WHERE telefono_1 IS NOT NULL
UNION
SELECT telefono_2, id_cliente
FROM stg_ventas WHERE telefono_2 IS NOT NULL;


-- Insertar productos
INSERT INTO producto (id_producto, nombre, categoria_id_categoria)
SELECT DISTINCT id_producto, nombre_producto, id_categoria
FROM stg_ventas;


-- Insertar pedidos
INSERT INTO pedido (id_pedido, fecha, cliente_id_cliente)
SELECT DISTINCT id_pedido, TO_DATE(fecha, 'YYYY-MM-DD'), id_cliente
FROM stg_ventas;


-- Insertar detalles
INSERT INTO detalle_pedido (cantidad, precio_venta,
                            pedido_id_pedido, producto_id_producto)
SELECT DISTINCT TO_NUMBER(cantidad), TO_NUMBER(precio_venta),
                id_pedido, id_producto
FROM stg_ventas;


-- Ejecutar 03_validacion.sql antes de confirmar.
-- COMMIT o ROLLBACK según el resultado.