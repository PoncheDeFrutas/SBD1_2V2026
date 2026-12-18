-- SBD1
-- Agregaciones | Limpieza opcional
-- Ejecutar únicamente para retirar los datos de esta sesión.
-- Las vistas pueden omitirse si ya fueron eliminadas.
DROP VIEW v_unidades_pedido_demo;
DROP VIEW v_productos_cat11;

DELETE FROM detalle_pedido WHERE pedido_id_pedido IN ('PED11','PED12','PED13','PED14','PED15','PED16');
DELETE FROM pedido WHERE id_pedido IN ('PED11','PED12','PED13','PED14','PED15','PED16');
DELETE FROM cliente_telefono WHERE cliente_id_cliente IN ('CLI11','CLI12','CLI13','CLI14','CLI15');
DELETE FROM producto WHERE id_producto IN ('PRO11','PRO12','PRO13','PRO14','PRO15','PRO16','PRO17');
DELETE FROM cliente WHERE id_cliente IN ('CLI11','CLI12','CLI13','CLI14','CLI15');
DELETE FROM categoria WHERE id_categoria IN ('CAT11','CAT12','CAT13','CAT14');
COMMIT;
