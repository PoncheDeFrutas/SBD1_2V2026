-- SBD1
-- Backend 01 | Datos iniciales de TechStore GT

-- Categoria
INSERT INTO categoria (id_categoria, nombre)
    VALUES ('CAT01', 'Periféricos');
INSERT INTO categoria (id_categoria, nombre)
    VALUES ('CAT02', 'Almacenamiento');
INSERT INTO categoria (id_categoria, nombre)
    VALUES ('CAT03', 'Monitores');
INSERT INTO categoria (id_categoria, nombre)
    VALUES ('CAT04', 'Redes');
INSERT INTO categoria (id_categoria, nombre)
    VALUES ('CAT05', 'Impresión');


-- Cliente
INSERT INTO cliente (id_cliente, nombre, correo, calle, zona)
    VALUES ('CLI01', 'Ana López', 'ana@example.test', '6a avenida 10-20', 'Zona 1');
INSERT INTO cliente (id_cliente, nombre, correo, calle, zona)
    VALUES ('CLI02', 'Luis Pérez', 'luis@example.test', '2a calle 4-15', 'Zona 7');
INSERT INTO cliente (id_cliente, nombre, correo, calle, zona)
    VALUES ('CLI03', 'María Díaz', 'maria@example.test', '4a avenida 8-12', 'Zona 11');
INSERT INTO cliente (id_cliente, nombre, correo, calle, zona)
    VALUES ('CLI04', 'Carlos Ruiz', 'carlos@example.test', '10a calle 3-18', 'Zona 12');
INSERT INTO cliente (id_cliente, nombre, correo, calle, zona)
    VALUES ('CLI05', 'Elena Soto', 'elena@example.test', '3a calle 5-10', 'Zona 3');


-- Cliente Telefono
INSERT INTO cliente_telefono (telefono, id_cliente)
    VALUES ('5550-0101', 'CLI01');
INSERT INTO cliente_telefono (telefono, id_cliente)
    VALUES ('5550-0102', 'CLI01');
INSERT INTO cliente_telefono (telefono, id_cliente)
    VALUES ('5550-0201', 'CLI02');
INSERT INTO cliente_telefono (telefono, id_cliente)
    VALUES ('5550-0301', 'CLI03');
INSERT INTO cliente_telefono (telefono, id_cliente)
    VALUES ('5550-0401', 'CLI04');
INSERT INTO cliente_telefono (telefono, id_cliente)
    VALUES ('5550-0501', 'CLI05');


-- Producto
INSERT INTO producto (id_producto, nombre, id_categoria)
    VALUES ('PRO01', 'Teclado mecánico', 'CAT01');
INSERT INTO producto (id_producto, nombre, id_categoria)
    VALUES ('PRO02', 'Mouse inalámbrico', 'CAT01');
INSERT INTO producto (id_producto, nombre, id_categoria)
    VALUES ('PRO03', 'SSD 1 TB', 'CAT02');
INSERT INTO producto (id_producto, nombre, id_categoria)
    VALUES ('PRO04', 'Memoria USB 64 GB', 'CAT02');
INSERT INTO producto (id_producto, nombre, id_categoria)
    VALUES ('PRO05', 'Monitor 24 pulgadas', 'CAT03');
INSERT INTO producto (id_producto, nombre, id_categoria)
    VALUES ('PRO06', 'Monitor 27 pulgadas', 'CAT03');
INSERT INTO producto (id_producto, nombre, id_categoria)
    VALUES ('PRO07', 'Router', 'CAT04');
INSERT INTO producto (id_producto, nombre, id_categoria)
    VALUES ('PRO08', 'Cable de red', 'CAT04');


-- Pedido
INSERT INTO pedido (id_pedido, fecha, id_cliente)
    VALUES ('PED01', DATE '2026-12-01', 'CLI01');
INSERT INTO pedido (id_pedido, fecha, id_cliente)
    VALUES ('PED02', DATE '2026-12-02', 'CLI02');
INSERT INTO pedido (id_pedido, fecha, id_cliente)
    VALUES ('PED03', DATE '2026-12-03', 'CLI03');
INSERT INTO pedido (id_pedido, fecha, id_cliente)
    VALUES ('PED04', DATE '2026-12-04', 'CLI04');
INSERT INTO pedido (id_pedido, fecha, id_cliente)
    VALUES ('PED05', DATE '2026-12-05', 'CLI01');
INSERT INTO pedido (id_pedido, fecha, id_cliente)
    VALUES ('PED06', DATE '2026-12-06', 'CLI02');
INSERT INTO pedido (id_pedido, fecha, id_cliente)
    VALUES ('PED07', DATE '2026-12-07', 'CLI03');


-- Detalle Pedido
INSERT INTO detalle_pedido (cantidad, precio_venta, id_pedido, id_producto)
    VALUES (2, 350, 'PED01', 'PRO01');
INSERT INTO detalle_pedido (cantidad, precio_venta, id_pedido, id_producto)
    VALUES (1, 150, 'PED01', 'PRO02');
INSERT INTO detalle_pedido (cantidad, precio_venta, id_pedido, id_producto)
    VALUES (1, 550, 'PED02', 'PRO03');
INSERT INTO detalle_pedido (cantidad, precio_venta, id_pedido, id_producto)
    VALUES (3, 65, 'PED02', 'PRO04');
INSERT INTO detalle_pedido (cantidad, precio_venta, id_pedido, id_producto)
    VALUES (1, 950, 'PED03', 'PRO05');
INSERT INTO detalle_pedido (cantidad, precio_venta, id_pedido, id_producto)
    VALUES (1, 120, 'PED03', 'PRO02');
INSERT INTO detalle_pedido (cantidad, precio_venta, id_pedido, id_producto)
    VALUES (1, 1450, 'PED04', 'PRO06');
INSERT INTO detalle_pedido (cantidad, precio_venta, id_pedido, id_producto)
    VALUES (2, 540, 'PED04', 'PRO03');
INSERT INTO detalle_pedido (cantidad, precio_venta, id_pedido, id_producto)
    VALUES (1, 340, 'PED05', 'PRO01');
INSERT INTO detalle_pedido (cantidad, precio_venta, id_pedido, id_producto)
    VALUES (2, 60, 'PED05', 'PRO04');
INSERT INTO detalle_pedido (cantidad, precio_venta, id_pedido, id_producto)
    VALUES (1, 925, 'PED06', 'PRO05');
INSERT INTO detalle_pedido (cantidad, precio_venta, id_pedido, id_producto)
    VALUES (1, 130, 'PED06', 'PRO02');


-- Inventario: existencias actuales, posteriores a las ventas historicas
INSERT INTO inventario (id_producto, stock) VALUES ('PRO01', 10);
INSERT INTO inventario (id_producto, stock) VALUES ('PRO02', 15);
INSERT INTO inventario (id_producto, stock) VALUES ('PRO03', 5);
INSERT INTO inventario (id_producto, stock) VALUES ('PRO04', 20);
INSERT INTO inventario (id_producto, stock) VALUES ('PRO05', 8);
INSERT INTO inventario (id_producto, stock) VALUES ('PRO06', 4);
INSERT INTO inventario (id_producto, stock) VALUES ('PRO07', 6);
INSERT INTO inventario (id_producto, stock) VALUES ('PRO08', 0);

COMMIT;
