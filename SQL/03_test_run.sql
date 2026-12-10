-- Display available databases on the MySQL server
SHOW DATABASES;

-- Confirm the active database
SELECT DATABASE();

-- Display tables available in the project database
SHOW TABLES;

-- Verify that the imported source table exists and inspect its structure
DESCRIBE superstore_corrected;

-- Confirm the number of imported records
SELECT COUNT(*) AS imported_record_count
FROM superstore_corrected;
