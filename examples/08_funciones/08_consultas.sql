-- SBD1
-- Funciones 08 | Consultas intermedias

-- Mostrar los detalles con al menos dos unidades, clasificados según
-- el subtotal (Alto si es >= Q400, Regular en caso contrario),
-- ordenados de mayor a menor subtotal.

-- Identificar la tabla y las columnas
SELECT pedido_id_pedido, producto_id_producto FROM detalle_pedido;

-- Calcular el subtotal
SELECT pedido_id_pedido, producto_id_producto,
       cantidad * precio_venta AS subtotal
FROM detalle_pedido;

-- Clasificar los detalles utilizando CASE
SELECT pedido_id_pedido, producto_id_producto,
       cantidad * precio_venta AS subtotal,
       CASE
           WHEN cantidad * precio_venta >= 400 THEN 'Alto'
           ELSE 'Regular'
       END AS clasificacion
FROM detalle_pedido;

-- Filtrar por cantidad
SELECT pedido_id_pedido, producto_id_producto,
       cantidad * precio_venta AS subtotal,
       CASE
           WHEN cantidad * precio_venta >= 400 THEN 'Alto'
           ELSE 'Regular'
       END AS clasificacion
FROM detalle_pedido
WHERE cantidad >= 2;

-- Ordenar por subtotal descendente utilizando el alias
-- Resultado esperado: PED04 / PRO03 / 1080 / Alto
--                     PED01 / PRO02 /  251 / Regular
--                     PED02 / PRO04 /  195 / Regular
--                     PED05 / PRO04 /  120 / Regular
SELECT pedido_id_pedido, producto_id_producto,
       cantidad * precio_venta AS subtotal,
       CASE
           WHEN cantidad * precio_venta >= 400 THEN 'Alto'
           ELSE 'Regular'
       END AS clasificacion
FROM detalle_pedido
WHERE cantidad >= 2
ORDER BY subtotal DESC, pedido_id_pedido, producto_id_producto;


-- Mostrar los monitores utilizando una descripción y una búsqueda
-- independiente de mayúsculas; ordenar por nombre.
-- Resultado esperado: PRO05 y PRO06
SELECT id_producto || ' - ' || UPPER(nombre) AS descripcion
FROM producto
WHERE LOWER(nombre) LIKE 'monitor%'
ORDER BY nombre;


-- Mostrar pedidos de la primera semana de diciembre de 2026
-- con la fecha formateada y una fecha estimada de entrega.
-- Resultado esperado: 6 filas
SELECT id_pedido, TO_CHAR(fecha, 'DD/MM/YYYY') AS fecha_pedido,
       TO_CHAR(fecha + 7, 'DD/MM/YYYY') AS fecha_entrega
FROM pedido
WHERE fecha >= DATE '2026-12-01' AND fecha < DATE '2026-12-08'
ORDER BY fecha, id_pedido;
