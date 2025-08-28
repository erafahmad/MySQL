-- MySQL Subqueries

-- A subquery is a query nested inside another query. -- Subqueries are useful for breaking down complex problems into smaller parts.

-- Types of Subqueries
-- Scalar Subquery - Returns one value (AVG, MAX, etc)
-- Subquery with IN - Returns multiple values
-- Subquery in SELECT - Shows related calculated value
-- Subquery in FROM - Acts as a virtual table

-- Subqueries can be used in
-- 1. SELECT statements
-- 2. WHERE clauses
-- 3. FROM clauses

-- Scalar Subquery
select id, name, salary
from users
where salary > {
    select avg(salary) from users
};

-- Subquery with IN
select id, name, referred_by_id
from users
where referred_by_id in (
    select id from users where salary > 750000
);

-- Subquery in SELECT
select name, salary,
    (select avg(salary) from users) as avg_salary
from users;


