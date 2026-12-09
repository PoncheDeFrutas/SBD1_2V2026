-- SBD1
-- Integridad 03 | NOT NULL

-- Crear un punto de guardado
SAVEPOINT prueba_nn;


-- Caso 1: Un registro con nombre valido
INSERT INTO categoria (id_categoria, nombre_categoria)
    VALUES ('CAT-03', 'Almacenamiento');

SELECT * FROM categoria WHERE id_categoria = 'CAT-03';


-- Error 1: Un nombre nulo. ORA-01400
INSERT INTO categoria (id_categoria, nombre_categoria)
    VALUES ('CAT-04', NULL);


-- Error 2: Un nombre vacio. ORA-01400
-- Oracle interpreta una cadena vacia como NULL
INSERT INTO categoria (id_categoria, nombre_categoria)
    VALUES ('CAT-04', '');


-- Error 3: Omitir una columna obligatoria sin DEFAULT. ORA-01400
INSERT INTO categoria (id_categoria)
    VALUES ('CAT-04');


-- Verificar que no se insertaron los registros invalidos
-- Resultado esperado: 0
SELECT COUNT(*) AS total
FROM categoria
WHERE id_categoria = 'CAT-04';


-- Conservar los datos iniciales
ROLLBACK TO prueba_nn;