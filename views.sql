-- MySQL Views

-- 1. Views act like saved SELECT queries.
-- 2. Views are not duplicated data.
-- 3. Changes to base tables are reflected automatically.
-- 4. Great for simplifying complex queries or created filtered access.

-- Creating a View
create view high_salary_users AS
select id, name, salary
from users
where salary > 70000

-- Querying the View
select * from high_salary_users;

-- Dropping/ Deleting a View
drop view high_salary_users;

