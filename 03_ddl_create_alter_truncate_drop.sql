-- PROGRAM 2: DDL (uses *_demo tables so your real data stays safe)
-- Step 1: CREATE - build a new table
CREATE TABLE employees_demo (
  employee_id INT PRIMARY KEY,
  first_name  VARCHAR(50),
  last_name   VARCHAR(50),
  age         INT
);

CREATE TABLE customers_demo (
  customer_id INT PRIMARY KEY,
  first_name  VARCHAR(50)
);

-- Step 2: ALTER - add a column to an existing table
ALTER TABLE customers_demo ADD email VARCHAR(100);

-- Put a row in to see TRUNCATE work
INSERT INTO customers_demo (customer_id, first_name, email)
VALUES (1, 'Mary', 'mary@example.com');

-- Step 3: TRUNCATE - delete all rows, keep the table
TRUNCATE TABLE customers_demo;
SELECT COUNT(*) FROM customers_demo;   -- returns 0

-- Step 4: DROP - delete the table itself
DROP TABLE customers_demo;
DROP TABLE employees_demo;
