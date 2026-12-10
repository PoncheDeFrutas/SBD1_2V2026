-- SBD1
-- DML 02 | Selección de registros

-- Consultar todos los registros
SELECT * FROM producto;
SELECT * FROM detalle_pedido;


-- Operadores de Comparación

-- Igual (=)
SELECT * FROM producto WHERE id_categoria = 'CAT-01';

-- Distinto (<>)
SELECT * FROM producto WHERE id_categoria <> 'CAT-01';

-- Mayor que (>)
SELECT * FROM detalle_pedido WHERE cantidad > 1;

-- Menor que (<)
SELECT * FROM detalle_pedido WHERE cantidad < 2;

-- Mayor o igual (>=)
SELECT * FROM detalle_pedido WHERE cantidad >= 2;

-- Menor o igual (<=)
SELECT * FROM detalle_pedido WHERE cantidad <= 1;


-- Buscar registros que no existen
SELECT * FROM producto WHERE id_categoria = 'CAT-99';


-- Operadores Lógicos

-- AND: ambas condiciones se deben cumplir
SELECT * FROM detalle_pedido
WHERE id_pedido = 'P-001'
    AND cantidad >= 2;


-- OR: al menos una condición se debe cumplir
SELECT * FROM detalle_pedido
WHERE id_pedido = 'P-001'
    OR cantidad >= 2;


-- NOT: negar una condición
SELECT * FROM detalle_pedido
WHERE NOT (id_pedido = 'P-001');


-- Combinar condiciones utilizando paréntesis
SELECT * FROM detalle_pedido
WHERE id_pedido = 'P-001'
    AND (cantidad = 1 OR cantidad = 2);


-- ¿Qué sucede si quitamos los paréntesis?
SELECT * FROM detalle_pedido
WHERE id_pedido = 'P-001'
    AND cantidad = 1 OR cantidad = 2;


-- Trabajar con valores NULL
SELECT * FROM dispositivo_dml;

-- Buscar dispositivos sin serie
SELECT * FROM dispositivo_dml WHERE serie IS NULL;

-- Buscar dispositivos con serie
SELECT * FROM dispositivo_dml WHERE serie IS NOT NULL;

-- Buscar dispositivos sin estado
SELECT * FROM dispositivo_dml WHERE estado IS NULL;

-- Buscar dispositivos con estado
SELECT * FROM dispositivo_dml WHERE estado IS NOT NULL;


-- Comparar NULL utilizando =
-- No devuelve registros
SELECT * FROM dispositivo_dml WHERE estado = NULL;