-- GROUP BY in MySQL

-- The GROUP BY clause is used to group rows that have the same values in specified columns. It is typically used with aggregate functions like COUNT, SUM, AVG, MIN or MAX

-- GROUP BY
select gender , avg(salary) as avg_salary
from users
group by gender;

-- GROUP BY with COUNT
select referred_by_id, count(*) as total_referred
from users
where referred_by_id is not NULL
group by referred_by_id;


-- HAVING Clause
-- The HAVING clause is used to filter groups after aggregation - similar to how WHERE filters individual rows.

select gender, avg(salary) as avg_salary
from users
group by gender
having avg(salary) > 75000;

select referred_by_id, count(*) as total_referred
from users
where referred_by_id is not NULL
group by referred_by_id
having count(*) > 1;


-- ROLLUP
-- To get subtotals and grand totals you can use ROLLUP

select gender, count(*) as total_users
from users
group by gender with rollup;

------------------------------------------------------

-- 1. WHERE - Filters rows before grouping
-- 2. GROUP BY - Groups rows based on column values
-- 3. HAVING - Filters groups after aggregation

