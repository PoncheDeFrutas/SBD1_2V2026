-- SBD1
-- Integridad 05 | CHECK

-- Crear un punto de guardado
SAVEPOINT prueba_check;


-- Caso 1: Cantidad cero. ORA-02290 (CK_DETALLE_CANTIDAD)
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
    VALUES ('P-001', 'PR-03', 0, 850);

SELECT COUNT(*) AS total FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-03';


-- Caso 2: Cantidad negativa. ORA-02290 (CK_DETALLE_CANTIDAD)
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
    VALUES ('P-001', 'PR-03', -5, 850);

SELECT COUNT(*) AS total FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-03';


-- Caso 3: Cantidad nula. ORA-01400 (NOT NULL)
-- CHECK por si solo no rechaza los valores NULL.
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
    VALUES ('P-001', 'PR-03', NULL, 850);

SELECT COUNT(*) AS total FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-03';


-- Caso 4: Cantidad positiva. Aceptado
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_venta)
    VALUES ('P-001', 'PR-03', 2, 850);

SELECT * FROM detalle_pedido
WHERE id_pedido = 'P-001' AND id_producto = 'PR-03';


-- Conservar los datos iniciales
ROLLBACK TO prueba_check;


-- CHECK entre dos columnas
CREATE TABLE periodo_demo (
    id_periodo NUMBER(6) CONSTRAINT pk_periodo_demo PRIMARY KEY,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    CONSTRAINT ck_periodo_fechas CHECK (fecha_fin >= fecha_inicio)
);


SAVEPOINT prueba_fechas;


-- Caso 5: Fecha final posterior a la inicial. Aceptado
INSERT INTO periodo_demo (id_periodo, fecha_inicio, fecha_fin)
    VALUES (1, DATE '2026-12-09', DATE '2026-12-10');


-- Caso 6: Fecha final anterior a la inicial.
-- ORA-02290 (CK_PERIODO_FECHAS)
INSERT INTO periodo_demo (id_periodo, fecha_inicio, fecha_fin)
    VALUES (2, DATE '2026-12-10', DATE '2026-12-09');


-- Caso 7: Fechas iguales. Aceptado
INSERT INTO periodo_demo (id_periodo, fecha_inicio, fecha_fin)
    VALUES (3, DATE '2026-12-09', DATE '2026-12-09');


-- Resultado esperado: Registros 1 y 3
SELECT * FROM periodo_demo ORDER BY id_periodo;


-- Conservar la tabla auxiliar vacia
ROLLBACK TO prueba_fechas;