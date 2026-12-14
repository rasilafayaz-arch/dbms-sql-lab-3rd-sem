-- PROGRAM 11: Set operations
-- Step 1: UNION - everyone from both tables (duplicates removed)
SELECT first_name, last_name FROM customers
UNION
SELECT first_name, last_name FROM employees;

-- Step 2: INTERSECT - people who are in BOTH tables
SELECT first_name, last_name FROM customers
INTERSECT
SELECT first_name, last_name FROM employees;

-- Step 3: EXCEPT - customers who are NOT employees
-- (Oracle uses MINUS instead of EXCEPT)
SELECT first_name, last_name FROM customers
EXCEPT
SELECT first_name, last_name FROM employees;
