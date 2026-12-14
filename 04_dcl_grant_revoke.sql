-- PROGRAM 3: DCL (PostgreSQL style; run as an admin user)
-- Step 1: create a user to test with
CREATE USER john_doe WITH PASSWORD 'change_me';

-- Step 2: GRANT - give privileges
GRANT SELECT, INSERT ON employees TO john_doe;

-- john_doe can now SELECT and INSERT on employees, nothing else.

-- Step 3: REVOKE - take the privileges back
REVOKE SELECT, INSERT ON employees FROM john_doe;

-- MySQL version of the same idea:
--   GRANT SELECT, INSERT ON mydb.employees TO 'john_doe'@'localhost';
--   REVOKE SELECT, INSERT ON mydb.employees FROM 'john_doe'@'localhost';
