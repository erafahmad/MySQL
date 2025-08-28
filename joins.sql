-- SQL JOINs in MySQL

-- Joins are used to combine rows from two or more tables based on related columns - usually a foreign key in one table referencing a primary key in another.

-- 1. INNER JOIN - Returns only the matching rows from both tables.
-- 2. LEFT JOIN - Returns all rows from the left table and matching rows from the right table.
-- 3. RIGHT JOIN - Returns all rows from the right table and matching rows from the left table.


-- INNER JOIN
select users.name, addresses.city
from users
inner join addresses on users.id = addresses.user_id;

-- LEFT JOIN
select users.name, addresses.city
from users
left join addresses on users.id = addresses.user_id;

-- RIGHT JOIN
select users.name, addresses.city
from users
right join addresses on users.id = addresses.user_id;

------------------------------------------------------

-- SQL UNION and UNION ALL

-- 1. UNION - Combines results, removes duplicates
-- 2. UNION ALL - Combines results, keeps duplicates

create table admin_users (
    id int auto_increment primary key,
    name varchar(100),
    email varchar(100),
    gender enum('Male', 'Female', 'Other'),
    date_of_birth date,
    salary int
);
INSERT INTO admin_users (id, name, email, gender, date_of_birth, salary) VALUES
(101, 'Anil Kumar', 'anil@example.com', 'Male', '1985-04-12', 60000),
(102, 'Pooja Sharma', 'pooja@example.com', 'Female', '1992-09-20', 58000),
(103, 'Rakesh Yadav', 'rakesh@example.com', 'Male', '1989-11-05', 54000),
(104, 'Fatima Begum', 'fatima@example.com', 'Female', '1990-06-30', 62000);

-- UNION
select name from users
UNION
select name from admin_users;

select name, salary from users
UNION
select name, salary from admin_users;

select name, 'User' as role from users
UNION
select name, 'Admin' as role from admin_users;

select name from users
UNION
select name from admin_users
order by name;

-- UNION ALL
select name from users
UNION ALL
select name from admin_users;

