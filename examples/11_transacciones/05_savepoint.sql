-- SBD1
-- Transacciones 05 | SAVEPOINT
-- Estado inicial: 10 unidades.

UPDATE inventario SET stock = stock - 2 WHERE id_producto = 'PRO01';
SELECT * FROM inventario WHERE id_producto = 'PRO01';
-- Resultado: 8.

SAVEPOINT tras_dos;

UPDATE inventario SET stock = stock - 3 WHERE id_producto = 'PRO01';
SELECT * FROM inventario WHERE id_producto = 'PRO01';
-- Resultado: 5.

ROLLBACK TO tras_dos;
SELECT * FROM inventario WHERE id_producto = 'PRO01';
-- Resultado: 8. Solo se deshizo el último descuento.

COMMIT;

-- Restablecer el estado de práctica.
UPDATE inventario SET stock = 10 WHERE id_producto = 'PRO01';
COMMIT;
