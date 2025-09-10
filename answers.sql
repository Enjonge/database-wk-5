-- QUESTION1
-- First check if database exists
SELECT SCHEMA_NAME 
FROM INFORMATION_SCHEMA.SCHEMATA 
WHERE SCHEMA_NAME = 'salesdb';

-- Then check if table exists in that database
SELECT TABLE_NAME 
FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_SCHEMA = 'salesdb' 
AND TABLE_NAME = 'customers';

-- Finally check if index exists
SELECT INDEX_NAME 
FROM INFORMATION_SCHEMA.STATISTICS 
WHERE TABLE_SCHEMA = 'salesdb' 
AND TABLE_NAME = 'customers' 
AND INDEX_NAME = 'IdxPhone';

-- QUESTION 2
-- Check if user exists
CREATE USER IF NOT EXISTS 'bob'@'localhost' IDENTIFIED BY 'S$cu3r3!';

-- QUESTION 3--
GRANT INSERT ON salesdb.* TO 'bob'@'localhost'; 

-- QUESTION 4--
ALTER USER 'bob'@'localhost' IDENTIFIED BY 'P$55!23';

