-- PROGRAM 5: Joins (employees + departments)
-- Step 1: INNER JOIN - only matching rows
SELECT e.employee_name, d.department_name
FROM employees e
INNER JOIN departments d ON e.department_id = d.id;

-- Step 2: LEFT JOIN - all employees, even with no department
SELECT e.employee_name, d.department_name
FROM employees e
LEFT JOIN departments d ON e.department_id = d.id;

-- Step 3: RIGHT JOIN - all departments, even with no employees
SELECT e.employee_name, d.department_name
FROM employees e
RIGHT JOIN departments d ON e.department_id = d.department_id;

-- Step 4: FULL JOIN
--   (a) standard / PostgreSQL / SQL Server:
SELECT e.employee_name, d.department_name
FROM employees e
FULL JOIN departments d ON e.employee_id = d.employee_id;

--   (b) MySQL (no FULL JOIN): LEFT JOIN UNION RIGHT JOIN
SELECT e.employee_name, d.department_name
FROM employees e
LEFT JOIN departments d ON e.employee_id = d.employee_id
UNION
SELECT e.employee_name, d.department_name
FROM employees e
RIGHT JOIN departments d ON e.employee_id = d.employee_id;

-- Step 5: CROSS JOIN - every employee with every department
SELECT e.employee_name, d.department_name
FROM employees e
CROSS JOIN departments d;

-- Step 6: SELF JOIN - table joined with itself (same-age pairs)
SELECT t1.employee_name AS emp1, t2.employee_name AS emp2, t1.age
FROM employees t1, employees t2
WHERE t1.age = t2.age AND t1.employee_id < t2.employee_id;

-- Step 7: NATURAL JOIN - joins on columns with the same name
SELECT * FROM employees NATURAL JOIN departments;
