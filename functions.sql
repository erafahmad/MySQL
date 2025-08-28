-- SQL Functions

-- It helps to analyze, transform, or summarize data in your tables.

-- 1. Aggregate Functions
-- These return a single value from a set of rows

-- COUNT()
select count(*) from users;

select count(*) from users where gender = 'Female';

-- MIN() and MAX()
select min(salary) as min_salary from users;    -- min_salary is a user defined new column

select max(salary) as max_salary from users;


-- SUM()
select sum(salary) as total_payroll from users;

-- AVG()
select avg(salary) as avg_salary from users;

-- Grouping with GROUP BY
select gender, avg(salary) as avg_salary
from users
GROUP BY gender;


-- 2. String Functions

-- LENGTH()
select name, length(name) as name_length from users;

-- LOWER() and UPPER()
select name, lower(name) as lowercase_name from users;

select name, upper(name) as uppercase_name from users;

-- CONCAT()
select concat(name, '<', email, '>') as user_contact from users;


-- 3. Date Functions

-- NOW()
select now();

-- YEAR(), MONTH(), DAY()
select name, year(date_of_birth) as birth_year from users;
select name, month(date_of_birth) as birth_month from users;
select name, day(date_of_birth) as birth_date from users;

-- DATEDIFF()
select name, DATEDIFF(curdate(), date_of_birth) as days_lived from users;

-- TIMESTAMPDIFF()
select name, TIMESTAMPDIFF(year, date_of_birth, curdate()) as age from users;


-- 4. Mathematical Functions

-- ROUND(), FLOOR(), CEIL()
select salary,
    round(salary) as rounded,
    floor(salary) as floored,
    ceil(salary) as ceiled
from users;

-- MOD()
select id, mod(id, 2) as remainder from users;


-- 5. Conditional Functions

-- IF()
select name, gender,
    if(gender = 'Female', 'Yes', 'No') as is_female
from users;

------------------------------------------------------

-- Summary Table
\
-- COUNT() - Count rows
-- SUM() - Total of a column
-- AVG() - Average of values
-- MIN() - Lowest value
-- MAX() - Highest value
-- LENGTH() - String length
-- LOWER() - lowercase
-- UPPER() - uppercase
-- CONCAT() - Merge strings
-- MOW() - Current date and time
-- YEAR() - Extracts year
-- MONTH() - Extracts month
-- DAY() - Extracts day
-- DATEDIFF() - Number of days bw today and birthdate
-- TIMESTAMPDIFF() - Gives age
-- ROUND() - Rounding numbers 
-- FLOOR()
-- CEIL()
-- MOD() - Find even or odd user IDs
-- IF() - Conditional logic