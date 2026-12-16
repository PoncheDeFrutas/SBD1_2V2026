-- SBD1
-- Joins 04 | LEFT, RIGHT y FULL OUTER JOIN

-- Revisar las dos listas independientes
SELECT * FROM inscritos ORDER BY id_persona;
SELECT * FROM asistencia ORDER BY id_persona;


-- LEFT JOIN: conservar todos los inscritos
-- Resultado esperado: 3 filas. Ana (1) aparece sin asistencia.
SELECT i.id_persona AS id_inscrito, a.id_persona AS id_asistencia,
       i.nombre, a.hora
FROM inscritos i
LEFT JOIN asistencia a
    ON i.id_persona = a.id_persona
ORDER BY i.id_persona;


-- RIGHT JOIN: conservar todas las asistencias
-- Resultado esperado: 3 filas. El ID 4 aparece sin inscripción.
SELECT i.id_persona AS id_inscrito, a.id_persona AS id_asistencia,
       i.nombre, a.hora
FROM inscritos i
RIGHT JOIN asistencia a
    ON i.id_persona = a.id_persona
ORDER BY a.id_persona;


-- Invertir las tablas y utilizar LEFT JOIN
-- Resultado esperado: las mismas 3 filas que en RIGHT JOIN.
SELECT i.id_persona AS id_inscrito, a.id_persona AS id_asistencia,
       i.nombre, a.hora
FROM asistencia a
LEFT JOIN inscritos i
    ON a.id_persona = i.id_persona
ORDER BY a.id_persona;


-- FULL OUTER JOIN: conservar las filas de ambos lados
-- Resultado esperado: 4 filas. Parejas 2 y 3; sin pareja 1 y 4.
SELECT i.id_persona AS id_inscrito, a.id_persona AS id_asistencia,
       i.nombre, a.hora
FROM inscritos i
FULL OUTER JOIN asistencia a
    ON i.id_persona = a.id_persona
ORDER BY COALESCE(i.id_persona, a.id_persona);


-- Distinguir la ausencia de una fila de la ausencia de un dato.
-- Variante temporal: Luis sí asistió, pero su hora no fue registrada.
-- Ejecutar este bloque completo en la misma conexión.
SAVEPOINT demo_hora;

UPDATE asistencia SET hora = NULL WHERE id_persona = 2;

-- Resultado esperado: Ana (id_asistencia NULL), Luis (id_asistencia 2).
-- Ambos tienen hora NULL, pero solo Ana está sin pareja.
SELECT i.id_persona AS id_inscrito, a.id_persona AS id_asistencia,
       i.nombre, a.hora
FROM inscritos i
LEFT JOIN asistencia a
    ON i.id_persona = a.id_persona
ORDER BY i.id_persona;

ROLLBACK TO demo_hora;

-- Comprobar que se restauró la hora original de Luis (08:00)
SELECT * FROM asistencia ORDER BY id_persona;
