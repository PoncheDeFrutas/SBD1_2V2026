-- SBD1
-- Test Oracle Environment Connection
-- Use LAB_DB1 user to execute this script

SELECT DB_NAME() AS base_datos, @@VERSION AS version_sql_server;
GO

IF OBJECT_ID(N'dbo.test_table', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.test_table (
        id INT PRIMARY KEY,
        descripcion NVARCHAR(100) NOT NULL
    );
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.test_table WHERE id = 1)
BEGIN
    INSERT INTO dbo.test_table (id, descripcion)
    VALUES (1, N'Conexión correcta');
END;
GO

SELECT * FROM dbo.test_table;
GO
