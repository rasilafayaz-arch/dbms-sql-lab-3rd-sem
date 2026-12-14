-- PROGRAM 8: String functions
-- Step 1: CONCAT
SELECT CONCAT(first_name, ' ', last_name) AS full_name FROM employees;

-- Step 2: SUBSTRING (SUBSTR is the Oracle/SQLite/MySQL short name)
SELECT SUBSTRING(product_name FROM 1 FOR 5) AS substring FROM products;
SELECT SUBSTR(product_name, 1, 5)           AS substr_name FROM products;

-- Step 3: CHAR_LENGTH (LENGTH in many databases)
SELECT CHAR_LENGTH(product_name) AS length FROM products;
SELECT LENGTH(product_name)      AS length FROM products;

-- Step 4 and 5: UPPER and LOWER
SELECT UPPER(first_name) AS uppercase_first_name FROM employees;
SELECT LOWER(last_name)  AS lowercase_last_name  FROM employees;

-- Step 6: TRIM
SELECT TRIM(TRAILING ' ' FROM full_name) AS trimmed_full_name FROM customers;
SELECT TRIM(BOTH ' ' FROM full_name)     AS trimmed_both      FROM customers;

-- Step 7 and 8: LEFT and RIGHT
SELECT LEFT(product_name, 5)   AS left_product_name   FROM products;
SELECT RIGHT(order_number, 4)  AS right_order_number  FROM orders;

-- Step 9: REPLACE
SELECT REPLACE(description, 'old_string', 'new_string') AS replaced_description
FROM product_descriptions;
