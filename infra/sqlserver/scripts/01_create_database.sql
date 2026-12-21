-- Ejecutar conectado a la base de datos master como sa.
-- El nombre es exclusivo del laboratorio; puede modificarse si es necesario.
IF DB_ID(N'LAB_DB1') IS NULL
BEGIN
    CREATE DATABASE LAB_DB1;
END;
GO

SELECT name, state_desc
FROM sys.databases
WHERE name = N'LAB_DB1';
GO
