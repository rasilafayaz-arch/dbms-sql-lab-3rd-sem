-- PROGRAM 10: Conditional expressions
-- Step 1: CASE - label each order by size
SELECT order_id, total_amount,
  CASE
    WHEN total_amount > 1000 THEN 'High Value Order'
    WHEN total_amount > 500  THEN 'Medium Value Order'
    ELSE 'Low Value Order'
  END AS order_status
FROM orders;

-- Step 2: IF  (MySQL)
SELECT name, age, IF(age > 50, 'Senior', 'Junior') AS employee_category
FROM employees;

-- Step 3: COALESCE - first value that is not NULL
SELECT COALESCE(first_name, middle_name, 'Unknown') AS preferred_name
FROM employees;

-- Step 4: NULLIF - NULL when both values are equal
SELECT order_id, NULLIF(total_amount, discounted_amount) AS diff_amount
FROM orders;

-- Handy trick: NULLIF avoids divide-by-zero
SELECT order_id, total_amount / NULLIF(discounted_amount, 0) AS ratio
FROM orders;
