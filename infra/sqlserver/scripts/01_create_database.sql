-- SBD1
-- Create user and grant privileges
-- Use SA user to execute this script

IF DB_ID(N'LAB_DB1') IS NULL
BEGIN
    CREATE DATABASE LAB_DB1;
END;
GO

SELECT name, state_desc
FROM sys.databases
WHERE name = N'LAB_DB1';
GO
