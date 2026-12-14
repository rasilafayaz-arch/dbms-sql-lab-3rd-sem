-- PROGRAM 9: Date and time
-- Dialect notes:
--   MySQL      : DATE_ADD, DATE_SUB, TIMESTAMPDIFF, DATEDIFF, EXTRACT
--   PostgreSQL : DATE_PART, EXTRACT, TO_CHAR (use CURRENT_DATE without ())
--   Oracle     : TO_CHAR, EXTRACT
-- Run each step in the database that supports it.

-- Step 1-3: current date / time / timestamp
SELECT CURRENT_DATE()      AS current_date;
SELECT CURRENT_TIME()      AS current_time;
SELECT CURRENT_TIMESTAMP() AS current_timestamp;

-- Step 4: DATE_PART  (PostgreSQL)
SELECT DATE_PART('year',  DATE '2024-04-11') AS extracted_year;
SELECT DATE_PART('month', DATE '2024-04-11') AS extracted_month;

-- Step 5: DATE_ADD and DATE_SUB  (MySQL)
SELECT DATE_ADD('2024-04-11', INTERVAL 1 DAY) AS new_date;   -- 2024-04-12
SELECT DATE_SUB('2024-04-11', INTERVAL 1 DAY) AS new_date;   -- 2024-04-10

-- Step 6: EXTRACT
SELECT EXTRACT(YEAR FROM DATE '2024-04-11') AS extracted_part;  -- 2024

-- Step 7: TO_CHAR  (PostgreSQL / Oracle)
SELECT TO_CHAR(DATE '2024-04-11', 'YYYY-MM-DD') AS formatted_date;

-- Step 8: TIMESTAMPDIFF  (MySQL)
SELECT TIMESTAMPDIFF(DAY, '2024-04-10', '2024-04-11') AS difference;  -- 1

-- Step 9: DATEDIFF  (MySQL) date1 minus date2
SELECT DATEDIFF('2024-04-11', '2024-04-10') AS difference_in_days;    -- 1
