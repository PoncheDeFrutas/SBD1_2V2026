-- SBD1
-- Funciones 05 | Manejo de valores NULL

-- NVL: utilizar una alternativa cuando falta un valor
-- Resultado esperado: Sin nombre
SELECT NVL(CAST(NULL AS VARCHAR2(100)), 'Sin nombre') AS nombre FROM dual;

-- Cuando existe un valor, NVL lo conserva
SELECT NVL('Teclado mecánico', 'Sin nombre') AS nombre FROM dual;

-- Aplicar NVL a los productos importados
-- Todos tienen nombre porque la columna es NOT NULL
SELECT id_producto, nombre, NVL(nombre, 'Sin nombre') AS nombre_mostrado
FROM producto;


-- COALESCE: devolver el primer valor no nulo
SELECT COALESCE('Teclado mecánico', 'PRO01', 'Sin identificar') AS descripcion
FROM dual;

-- Si falta el nombre, utilizar el identificador
SELECT COALESCE(CAST(NULL AS VARCHAR2(100)), 'PRO01', 'Sin identificar') AS descripcion
FROM dual;

-- Si faltan ambos valores, utilizar el texto alternativo
SELECT COALESCE(CAST(NULL AS VARCHAR2(100)), CAST(NULL AS VARCHAR2(10)),
                'Sin identificar') AS descripcion
FROM dual;

-- Aplicar COALESCE sobre los datos importados
SELECT id_producto, COALESCE(nombre, id_producto, 'Sin identificar') AS descripcion
FROM producto;


-- Ejemplo opcional si existe stg_ventas (importación desorganizada)
-- SELECT id_cliente, NVL(telefono_2, 'Sin segundo teléfono') AS telefono
-- FROM stg_ventas;
-- SELECT id_cliente, COALESCE(telefono_2, telefono_1, 'Sin teléfono') AS telefono
-- FROM stg_ventas;
