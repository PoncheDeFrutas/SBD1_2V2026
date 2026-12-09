-- SBD1
-- Integridad 05 | CHECK

-- Crear un punto de guardado para deshacer los cambios si es necesario
SAVEPOINT prueba_check;

-- Caso 1: cantidad cero. ORA-02290 (CK_DETALLE_CANTIDAD)
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
VALUES ('P-001', 'PR-03', 0, 850);
SELECT COUNT(*) AS total FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-03';

-- Caso 2: cantidad negativa. ORA-02290 (CK_DETALLE_CANTIDAD)
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
VALUES ('P-001', 'PR-03', -5, 850);
SELECT COUNT(*) AS total FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-03';

-- Caso 3: cantidad nula. ORA-01400 (CK_DETALLE_CANTIDAD)
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
VALUES ('P-001', 'PR-03', NULL, 850);
SELECT COUNT(*) AS total FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-03';

-- Caso 4: cantidad positiva. Aceptado
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
VALUES ('P-001', 'PR-03', 2, 850);
SELECT * FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-03';

ROLLBACK TO prueba_check;

-- Caso 5: fechas en orden. Aceptado
CREATE TABLE periodo_demo (
    id_periodo NUMBER(6) CONSTRAINT pk_periodo_demo PRIMARY KEY,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    CONSTRAINT ck_periodo_fechas CHECK (fecha_fin >= fecha_inicio)
);

SAVEPOINT prueba_fechas;

INSERT INTO periodo_demo (id_periodo, fecha_inicio, fecha_fin)
VALUES (1, DATE '2026-12-09', DATE '2026-12-10');

INSERT INTO periodo_demo (id_periodo, fecha_inicio, fecha_fin)
VALUES (2, DATE '2026-12-10', DATE '2026-12-09');
SELECT * FROM periodo_demo ORDER BY id_periodo;

ROLLBACK TO prueba_fechas;

