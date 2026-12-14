-- SBD1
-- Funciones 07 | Expresiones regulares

-- Buscar identificadores que comienzan con PRO
SELECT id_producto FROM producto WHERE id_producto LIKE 'PRO%';

-- Validar el formato: PRO seguido de exactamente dos dígitos
-- Resultado esperado: 6 filas
SELECT id_producto FROM producto WHERE REGEXP_LIKE(id_producto, '^PRO[0-9]{2}$');

-- Buscar identificadores que no cumplen el formato
-- Resultado esperado: 0 filas
SELECT id_producto FROM producto WHERE NOT REGEXP_LIKE(id_producto, '^PRO[0-9]{2}$');


-- Comparar LIKE y REGEXP_LIKE con identificadores de prueba
-- LIKE acepta PRO125 aunque tenga tres dígitos
SELECT 'PRO125' AS codigo FROM dual WHERE 'PRO125' LIKE 'PRO%';

-- REGEXP_LIKE exige la estructura completa: 0 filas
SELECT 'PRO125' AS codigo FROM dual WHERE REGEXP_LIKE('PRO125', '^PRO[0-9]{2}$');

-- Validar un identificador correcto: 1 fila
SELECT 'PRO01' AS codigo FROM dual WHERE REGEXP_LIKE('PRO01', '^PRO[0-9]{2}$');

-- Rechazar letras en el correlativo: 0 filas
SELECT 'PROAB' AS codigo FROM dual WHERE REGEXP_LIKE('PROAB', '^PRO[0-9]{2}$');


-- Validar el formato de los teléfonos: cuatro dígitos, guion y cuatro dígitos
-- Resultado esperado: 6 filas
SELECT telefono FROM cliente_telefono
WHERE REGEXP_LIKE(telefono, '^[0-9]{4}-[0-9]{4}$');
