-- SBD1
-- Agregaciones 01 | Datos iniciales de TechStore GT
-- Requisito: ejecutar examples/01_modelado/tetchStore.ddl una sola vez.
-- Identificadores 11 a 17: no coinciden con los datos de 09_joins.

-- categoria
INSERT INTO categoria (id_categoria, nombre)
    VALUES ('CAT11', 'Audio');
INSERT INTO categoria (id_categoria, nombre)
    VALUES ('CAT12', 'Redes');
INSERT INTO categoria (id_categoria, nombre)
    VALUES ('CAT13', 'Accesorios');
INSERT INTO categoria (id_categoria, nombre)
    VALUES ('CAT14', 'Impresión');

-- cliente
INSERT INTO cliente (id_cliente, nombre, correo, calle, zona)
    VALUES ('CLI11', 'Elena Soto', 'clase11@example.com', '6a avenida', 'Zona 3');
INSERT INTO cliente (id_cliente, nombre, correo, calle, zona)
    VALUES ('CLI12', 'Mario Paz', 'clase12@example.com', '6a avenida', 'Zona 1');
INSERT INTO cliente (id_cliente, nombre, correo, calle, zona)
    VALUES ('CLI13', 'Lucía León', 'clase13@example.com', '6a avenida', 'Zona 2');
INSERT INTO cliente (id_cliente, nombre, correo, calle, zona)
    VALUES ('CLI14', 'David Cruz', 'clase14@example.com', '6a avenida', 'Zona 3');
INSERT INTO cliente (id_cliente, nombre, correo, calle, zona)
    VALUES ('CLI15', 'Sofía Reyes', 'clase15@example.com', '6a avenida', 'Zona 1');

-- cliente_telefono
INSERT INTO cliente_telefono (telefono, cliente_id_cliente)
    VALUES ('5551-1101', 'CLI11');
INSERT INTO cliente_telefono (telefono, cliente_id_cliente)
    VALUES ('5551-1102', 'CLI11');
INSERT INTO cliente_telefono (telefono, cliente_id_cliente)
    VALUES ('5551-1201', 'CLI12');
INSERT INTO cliente_telefono (telefono, cliente_id_cliente)
    VALUES ('5551-1301', 'CLI13');

-- producto
INSERT INTO producto (id_producto, nombre, categoria_id_categoria)
    VALUES ('PRO11', 'Audífonos', 'CAT11');
INSERT INTO producto (id_producto, nombre, categoria_id_categoria)
    VALUES ('PRO12', 'Micrófono', 'CAT11');
INSERT INTO producto (id_producto, nombre, categoria_id_categoria)
    VALUES ('PRO13', 'Router', 'CAT12');
INSERT INTO producto (id_producto, nombre, categoria_id_categoria)
    VALUES ('PRO14', 'Cable de red', 'CAT12');
INSERT INTO producto (id_producto, nombre, categoria_id_categoria)
    VALUES ('PRO15', 'Base portátil', 'CAT13');
INSERT INTO producto (id_producto, nombre, categoria_id_categoria)
    VALUES ('PRO16', 'Adaptador USB', 'CAT13');
INSERT INTO producto (id_producto, nombre, categoria_id_categoria)
    VALUES ('PRO17', 'Impresora', 'CAT14');

-- pedido
INSERT INTO pedido (id_pedido, fecha, cliente_id_cliente)
    VALUES ('PED11', DATE '2026-12-11', 'CLI11');
INSERT INTO pedido (id_pedido, fecha, cliente_id_cliente)
    VALUES ('PED12', DATE '2026-12-12', 'CLI12');
INSERT INTO pedido (id_pedido, fecha, cliente_id_cliente)
    VALUES ('PED13', DATE '2026-12-13', 'CLI11');
INSERT INTO pedido (id_pedido, fecha, cliente_id_cliente)
    VALUES ('PED14', DATE '2026-12-14', 'CLI13');
INSERT INTO pedido (id_pedido, fecha, cliente_id_cliente)
    VALUES ('PED15', DATE '2026-12-15', 'CLI14');
INSERT INTO pedido (id_pedido, fecha, cliente_id_cliente)
    VALUES ('PED16', DATE '2026-12-16', 'CLI12');

-- detalle_pedido
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (2, 150, 'PED11', 'PRO11');
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (1, 300, 'PED11', 'PRO12');
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (1, 450, 'PED12', 'PRO13');
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (4, 25, 'PED12', 'PRO14');
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (3, 150, 'PED13', 'PRO11');
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (2, 100, 'PED13', 'PRO15');
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (2, 25, 'PED14', 'PRO14');
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (1, 100, 'PED14', 'PRO15');
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (1, 300, 'PED15', 'PRO12');
INSERT INTO detalle_pedido (cantidad, precio_venta, pedido_id_pedido, producto_id_producto)
    VALUES (3, 25, 'PED15', 'PRO14');

COMMIT;
