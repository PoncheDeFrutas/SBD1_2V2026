-- SBD1
-- Test Oracle Environment Connection
-- Use LAB_DB1 user to execute this script

-- Verify User
SELECT USER FROM dual;

-- Verify Current Schema
SELECT SYS_CONTEXT('USERENV', 'SESSION_USER') AS pdb
FROM dual;

-- Create a Test Table
CREATE TABLE test_table (
    id NUMBER PRIMARY KEY,
    message VARCHAR2(100) NOT null
);

-- Insert a Test Record
INSERT INTO test_table (id, message) VALUES (1, 'Connection Successful!');
COMMIT;

-- Query the Test Table
SELECT * FROM test_table;

