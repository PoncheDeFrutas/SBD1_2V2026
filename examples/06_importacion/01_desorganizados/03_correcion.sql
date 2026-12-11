-- SBD1
-- Importación 03 | Corrección de datos

-- Limpiar los campos con problemas de formato
UPDATE stg_ventas
SET id_cliente = UPPER(TRIM(id_cliente)),
    correo = LOWER(TRIM(correo)),
    nombre_categoria = TRIM(nombre_categoria);


-- Corregir la cantidad confirmada por el proveedor
UPDATE stg_ventas
SET cantidad = '1'
WHERE id_pedido = 'PED03'
    AND id_producto = 'PRO02'
    AND cantidad = '-1';


-- Verificar los datos corregidos
SELECT * FROM stg_ventas;