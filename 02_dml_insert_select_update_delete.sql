-- PROGRAM 1: DML (run the Setup program first)
-- Step 1: INSERT - add new rows
INSERT INTO customers (first_name, last_name) VALUES ('Mary', 'Doe');
INSERT INTO customers (first_name, last_name) VALUES ('Ravi', 'Kumar');
INSERT INTO employees (employee_name, department) VALUES ('Temp Worker', 'Sales');

-- Step 2: SELECT - read the rows back
SELECT first_name, last_name FROM customers;

-- Step 3: UPDATE - modify rows (always use WHERE!)
UPDATE employees
SET employee_name = 'John Doe', department = 'Marketing'
WHERE employee_name = 'Temp Worker';

SELECT employee_name, department FROM employees;

-- Step 4: DELETE - remove rows
DELETE FROM employees WHERE employee_name = 'John Doe';

SELECT * FROM employees;
