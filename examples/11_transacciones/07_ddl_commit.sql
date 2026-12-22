-- SBD1
-- Transacciones 07 | DDL y COMMIT implícito
-- Ejemplo opcional: en Oracle el DDL confirma cambios pendientes.
-- Usar una copia de práctica y cerrar transacciones previas.

UPDATE inventario SET stock = 7 WHERE id_producto = 'PRO01';
CREATE TABLE demo_tcl (id NUMBER);

ROLLBACK;
SELECT * FROM inventario WHERE id_producto = 'PRO01';
-- El stock sigue en 7. El CREATE TABLE confirmó el UPDATE previo.

DROP TABLE demo_tcl;
UPDATE inventario SET stock = 10 WHERE id_producto = 'PRO01';
COMMIT;
