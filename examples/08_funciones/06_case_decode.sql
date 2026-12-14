-- SBD1
-- Funciones 06 | Expresiones condicionales

-- CASE: clasificar detalles según la cantidad
SELECT pedido_id_pedido, producto_id_producto, cantidad,
       CASE
           WHEN cantidad >= 2 THEN 'Múltiple'
           ELSE 'Individual'
       END AS clasificacion
FROM detalle_pedido;


-- Clasificar los precios en tres niveles
SELECT producto_id_producto, precio_venta,
       CASE
           WHEN precio_venta >= 500 THEN 'Alto'
           WHEN precio_venta >= 100 THEN 'Medio'
           ELSE 'Bajo'
       END AS nivel_precio
FROM detalle_pedido;

-- ¿Qué sucede si invertimos el orden de las condiciones?
-- Un precio de Q550 se clasifica como Medio en lugar de Alto
SELECT producto_id_producto, precio_venta,
       CASE
           WHEN precio_venta >= 100 THEN 'Medio'
           WHEN precio_venta >= 500 THEN 'Alto'
           ELSE 'Bajo'
       END AS nivel_precio
FROM detalle_pedido;


-- DECODE: mostrar una etiqueta según el código de categoría
-- Los nombres oficiales se encuentran en la tabla categoria
SELECT nombre, categoria_id_categoria,
       DECODE(categoria_id_categoria,
              'CAT01', 'Periféricos',
              'CAT02', 'Almacenamiento',
              'CAT03', 'Monitores',
              'Otra categoría') AS categoria
FROM producto;

-- Evaluar el valor predeterminado de DECODE
SELECT DECODE('CAT99', 'CAT01', 'Periféricos', 'Otra categoría') AS categoria
FROM dual;
