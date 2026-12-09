-- SBD1
-- Integridad 03 | NOT NULL

-- Crear un punto de guardado para deshacer los cambios si es necesario
SAVEPOINT prueba_nn;

-- Caso 1: Un identificador nuevo
INSERT INTO categoria (id_categoria, nombre_categoria)
    VALUES ('CAT-03', 'Almacenamiento');

-- Verificar que se insertó el registro correctamente
SELECT * FROM categoria WHERE id_categoria = 'CAT-03';


-- Caso 2: Un nombre nulo
INSERT INTO categoria (id_categoria, nombre_categoria)
    VALUES ('CAT-04', NULL);


-- Error 1: Un nombre vacío. ORA-01400
INSERT INTO categoria (id_categoria, nombre_categoria)
    VALUES ('CAT-04', '');

-- Error 2: Omitir una columna obligatoria sin DEFAULT. ORA-01400
INSERT INTO categoria (id_categoria) VALUES ('CAT-04');


-- Verificar que no se insertó el registro nulo.
SELECT COUNT(*) AS total FROM categoria WHERE id_categoria = 'CAT-04';

-- Conservar los datos iniciales
ROLLBACK TO prueba_nn;
