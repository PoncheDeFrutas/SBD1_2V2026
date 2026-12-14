-- SBD1
-- Funciones 04 | Fechas y conversiones

-- Consultar las fechas originales
SELECT id_pedido, fecha FROM pedido ORDER BY fecha;

-- TO_CHAR: mostrar la fecha con otro formato
SELECT id_pedido, TO_CHAR(fecha, 'DD/MM/YYYY') AS fecha_formateada
FROM pedido ORDER BY fecha;

-- TO_DATE: convertir un texto en DATE
SELECT TO_DATE('03/12/2026', 'DD/MM/YYYY') AS fecha FROM dual;

-- Filtrar pedidos utilizando una fecha convertida
-- Resultado esperado: PED03
SELECT * FROM pedido WHERE fecha = TO_DATE('03/12/2026', 'DD/MM/YYYY');


-- EXTRACT: obtener componentes de la fecha
SELECT id_pedido, EXTRACT(YEAR FROM fecha) AS anio,
       EXTRACT(MONTH FROM fecha) AS mes,
       EXTRACT(DAY FROM fecha) AS dia
FROM pedido ORDER BY fecha;


-- Diferencia entre dos fechas
-- Resultado esperado: 5 días
SELECT DATE '2026-12-06' - DATE '2026-12-01' AS dias FROM dual;

-- SYSDATE: fecha y hora del servidor
SELECT SYSDATE FROM dual;

-- Días transcurridos desde cada pedido (resultado variable)
SELECT id_pedido, TRUNC(SYSDATE) - TRUNC(fecha) AS dias_transcurridos
FROM pedido ORDER BY fecha;

-- Comparar con una fecha fija para obtener resultados reproducibles
SELECT id_pedido, DATE '2026-12-14' - TRUNC(fecha) AS dias_transcurridos
FROM pedido ORDER BY fecha;


-- Agregar siete días a la fecha del pedido
SELECT id_pedido, fecha, fecha + 7 AS fecha_entrega
FROM pedido ORDER BY fecha;

-- ADD_MONTHS: agregar un mes de calendario
SELECT id_pedido, fecha, ADD_MONTHS(fecha, 1) AS siguiente_mes
FROM pedido ORDER BY fecha;
