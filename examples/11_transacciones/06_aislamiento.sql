-- SBD1
-- Transacciones 06 | Aislamiento
-- Abrir dos conexiones independientes a LAB_DB1 en FREEPDB1.
-- Autocommit desactivado. Usar READ COMMITTED (nivel predeterminado).
-- Ejecutar cada paso en la conexión indicada, no todo como un script.

-- Paso 1 | Sesión A: stock inicial 10.
UPDATE inventario SET stock = stock - 3 WHERE id_producto = 'PRO01';
SELECT * FROM inventario WHERE id_producto = 'PRO01';
-- A observa 7 unidades pendientes.

-- Paso 2 | Sesión B: ejecutar únicamente este SELECT.
-- SELECT * FROM inventario WHERE id_producto = 'PRO01';
-- B observa 10 unidades confirmadas.

-- Paso 3 | Sesión A.
-- COMMIT;

-- Paso 4 | Sesión B.
-- SELECT * FROM inventario WHERE id_producto = 'PRO01';
-- B observa 7 unidades confirmadas.

-- Paso 5 | Sesión A: restablecer después de confirmar.
-- UPDATE inventario SET stock = 10 WHERE id_producto = 'PRO01';
-- COMMIT;
