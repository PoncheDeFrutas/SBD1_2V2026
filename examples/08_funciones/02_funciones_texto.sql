-- SBD1
-- Funciones 02 | Funciones de texto

-- Evaluar una función sobre un literal utilizando DUAL
SELECT UPPER('Teclado mecánico') AS resultado FROM dual;

-- Aplicar la misma función a cada fila
SELECT nombre, UPPER(nombre) AS mayusculas FROM producto;

-- LOWER: convertir a minúsculas
SELECT nombre, LOWER(nombre) AS minusculas FROM producto;

-- INITCAP: inicial de cada palabra en mayúscula
SELECT nombre, INITCAP(nombre) AS nombre_formateado FROM cliente;


-- LENGTH: obtener la cantidad de caracteres
SELECT nombre, LENGTH(nombre) AS longitud FROM producto;

-- SUBSTR: obtener el prefijo y correlativo del identificador
SELECT id_producto, SUBSTR(id_producto, 1, 3) AS prefijo,
       SUBSTR(id_producto, 4, 2) AS correlativo
FROM producto;

-- INSTR: encontrar la posición de @ en el correo
SELECT correo, INSTR(correo, '@') AS posicion FROM cliente;

-- Combinar SUBSTR e INSTR para obtener el usuario del correo
SELECT correo, SUBSTR(correo, 1, INSTR(correo, '@') - 1) AS usuario
FROM cliente;


-- TRIM: eliminar espacios al inicio y al final
SELECT TRIM('  Teclado mecánico  ') AS resultado FROM dual;

-- REPLACE: quitar el guion de los teléfonos
SELECT telefono, REPLACE(telefono, '-', '') AS telefono_limpio
FROM cliente_telefono;


-- Concatenar el identificador y el nombre utilizando ||
SELECT id_producto || ' - ' || nombre AS descripcion FROM producto;

-- CONCAT: concatenar dos expresiones
SELECT CONCAT(id_producto, nombre) AS descripcion FROM producto;


-- Buscar nombres con un patrón en minúsculas
-- Con comparación sensible a mayúsculas: 0 filas
SELECT nombre FROM producto WHERE nombre LIKE 'monitor%';

-- Normalizar el texto durante la comparación
-- Resultado esperado: 2 filas
SELECT nombre FROM producto WHERE LOWER(nombre) LIKE 'monitor%';
