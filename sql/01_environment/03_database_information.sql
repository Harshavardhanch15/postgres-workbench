-- List all databases
SELECT datname FROM pg_database
ORDER BY datname;

----------------------------------------------------------


-- List all schemas
SELECT schema_name 
FROM information_schema.schemata
ORDER BY schema_name;

----------------------------------------------------------

-- List all tables

SELECT table_name
FROM information_schema.tables
WHERE table_name='public';

----------------------------------------------------------

-- Current database size

SELECT pg_size_pretty(pg_database_size(current_database()));
