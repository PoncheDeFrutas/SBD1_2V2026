-- SBD1
-- Transacciones 03 | COMMIT y ROLLBACK
-- Desactivar autocommit. Ejecutar por bloques.

-- 1. Estado inicial: 10 unidades.
SELECT * FROM inventario WHERE id_producto = 'PRO01';

-- 2. Descontar 3 unidades: 7 pendientes.
UPDATE inventario SET stock = stock - 3 WHERE id_producto = 'PRO01';
SELECT * FROM inventario WHERE id_producto = 'PRO01';

-- 3. Revertir el cambio: 10.
ROLLBACK;
SELECT * FROM inventario WHERE id_producto = 'PRO01';

-- 4. Confirmar el cambio: 7.
UPDATE inventario SET stock = stock - 3 WHERE id_producto = 'PRO01';
COMMIT;

-- 5. ROLLBACK no deshace un cambio confirmado: sigue en 7.
ROLLBACK;
SELECT * FROM inventario WHERE id_producto = 'PRO01';

-- Restablecer para el siguiente ejemplo.
UPDATE inventario SET stock = 10 WHERE id_producto = 'PRO01';
COMMIT;
