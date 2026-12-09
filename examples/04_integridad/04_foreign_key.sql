-- SBD1
-- Integridad 04 | FOREIGN KEY

-- Crear un punto de guardado
SAVEPOINT prueba_fk;


-- Caso 1: Un producto con categoria inexistente.
-- ORA-02291 (FK_PRODUCTO_CATEGORIA)
INSERT INTO producto (id_producto, nombre_producto, id_categoria)
    VALUES ('PR-99', 'Impresora', 'CAT-99');

-- Resultado esperado: 0
SELECT COUNT(*) AS total
FROM producto
WHERE id_producto = 'PR-99';


-- Caso 2: Un producto con categoria existente
INSERT INTO producto (id_producto, nombre_producto, id_categoria)
    VALUES ('PR-99', 'Impresora', 'CAT-01');

SELECT * FROM producto WHERE id_producto = 'PR-99';


-- Restaurar los datos iniciales
ROLLBACK TO prueba_fk;


-- Caso 3: Eliminar una categoria con productos asociados.
-- ORA-02292 (FK_PRODUCTO_CATEGORIA)
DELETE FROM categoria WHERE id_categoria = 'CAT-01';

-- La categoria y sus dos productos permanecen
SELECT * FROM categoria WHERE id_categoria = 'CAT-01';
SELECT * FROM producto WHERE id_categoria = 'CAT-01';


-- Caso 4: Eliminar una categoria sin productos asociados
INSERT INTO categoria (id_categoria, nombre_categoria)
    VALUES ('CAT-03', 'Almacenamiento');

DELETE FROM categoria WHERE id_categoria = 'CAT-03';

-- Resultado esperado: 0
SELECT COUNT(*) AS total
FROM categoria
WHERE id_categoria = 'CAT-03';


-- Caso 5: Limites de la integridad referencial
-- Una FK no garantiza que un pedido tenga detalles.
INSERT INTO pedido (id_pedido, fecha, id_cliente)
    VALUES ('P-004', DATE '2026-12-09', 'C-01');

SELECT * FROM pedido WHERE id_pedido = 'P-004';

-- Resultado esperado: 0 detalles
SELECT COUNT(*) AS total
FROM detalle_pedido
WHERE id_pedido = 'P-004';


-- Conservar los datos iniciales
ROLLBACK TO prueba_fk;