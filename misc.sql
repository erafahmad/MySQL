-- More on MySQL

-- 1. Logical Operators
-- These are used to combine multiple conditions in a WHERE clause.

-- AND - All conditions must be true
-- OR - At least one condition is true
-- NOT - Reverses a condition


-- 2. Add a Column to an Existing Table
alter table users
add column city varchar(100);


-- 3. Wildcard Operators

-- '%' - Matches any sequence ('A%' - starts with A)
-- '-' - Matches a single character ('_a' - second letter is a)


-- 4. LIMIT with OFFSET
select * from users
order by id
limit 5 offset 10;  -- skips the first 10 rows and returns the next 5

select * from users
order by id
limit 10, 5;


-- 5. DISTINCT Keyword
-- It is used to return only unique values.

select distinct gender from users;


-- 6. TRUNCATE Keyword
-- It removes all rows from a table, but keeps the table structure (It cannot be rolled back)

truncate table users;


-- 7. CHANGE vs MODIFY Column
-- Both CHANGE and MODIFY are used to alter existing columns in a table.
-- CHANGE rename and changes the datatype
-- MODIFY only changes the datatype



