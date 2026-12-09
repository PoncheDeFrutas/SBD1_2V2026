-- SBD1
-- Integridad 01 | Datos iniciales de TechStore GT
-- Requisito: ejecutar 03_ddl/06_techstore_ddl.sql una sola vez
-- Y tener las tablas Vacias .D

-- Insertar datos iniciales de TechStore GT

-- Categoria
INSERT INTO categoria (id_categoria, nombre_categoria)
    VALUES ('CAT-01', 'Periféricos');
INSERT INTO categoria (id_categoria, nombre_categoria)
    VALUES ('CAT-02', 'Pantallas');

-- Cliente
INSERT INTO cliente (id_cliente, nombre_cliente, correo, calle, zona)
    VALUES ('C-01', 'Ana López', 'ana@example.test', '5a avenida 10-20', 'Zona 1');
INSERT INTO cliente (id_cliente, nombre_cliente, correo, calle, zona)
    VALUES ('C-02', 'Luis Pérez', 'luis@example.test', '6a calle 12-30', 'Zona 4');

-- Cliente Telefono
INSERT INTO cliente_telefono (id_cliente, telefono)
    VALUES ('C-01', '5550-0101');
INSERT INTO cliente_telefono (id_cliente, telefono)
    VALUES ('C-01', '5550-0102');
INSERT INTO cliente_telefono (id_cliente, telefono)
    VALUES ('C-02', '5550-0201');

-- Producto
INSERT INTO producto (id_producto, nombre_producto, id_categoria)
    VALUES ('PR-01', 'Teclado', 'CAT-01');
INSERT INTO producto (id_producto, nombre_producto, id_categoria)
    VALUES ('PR-02', 'Ratón', 'CAT-01');
INSERT INTO producto (id_producto, nombre_producto, id_categoria)
    VALUES ('PR-03', 'Monitor', 'CAT-02');

-- Pedido
INSERT INTO pedido (id_pedido, fecha, id_cliente)
    VALUES ('P-001', DATE '2026-12-02', 'C-01');
INSERT INTO pedido (id_pedido, fecha, id_cliente)
    VALUES ('P-002', DATE '2026-12-03', 'C-02');

-- Detalle Pedido
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
    VALUES ('P-001', 'PR-01', 2, 150);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
    VALUES ('P-001', 'PR-02', 1, 80);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
    VALUES ('P-002', 'PR-01', 1, 140);
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
    VALUES ('P-002', 'PR-03', 2, 950);

-- Confirmar cuando todo este correcto
COMMIT;

-- Consultas para asegurarnos
SELECT * FROM categoria ORDER BY id_categoria;
SELECT * FROM cliente ORDER BY id_cliente;
SELECT * FROM cliente_telefono ORDER BY id_cliente, telefono;
SELECT * FROM producto ORDER BY id_producto;
SELECT * FROM pedido ORDER BY id_pedido;
SELECT * FROM detalle_pedido ORDER BY id_pedido, id_producto;