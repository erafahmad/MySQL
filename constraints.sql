-- MySQL Constraints

-- Constraints in MySQL are rules applied to table columns to ensure the accuracy,validity, and integrity of the data.

-- 1. UNIQUE Constraint
-- Ensures that all values in a column are different

create table users (
    id int primary key,
    email varchar(100) UNIQUE
);

alter table users
add constraints unique_email UNIQUE (email);


-- 2. NOT NULL Constraint
-- Ensures that a column cannot contain NULL values

create table users (
    id int primary key,
    name varchar(100) NOT NULL
);

alter table users 
modify column name varchar(100) NOT NULL;

alter table users 
modify column name varchar(100) NULL;


-- 3. CHECK Constraint
-- Ensures that values in a column satisfy a specific condition

alter table users
add constraints check_dob CHECK (date_of_birth > '2000-01-01');     -- check_dob is a user defined constraint


-- 4. DEFAULT Constraint
-- Sets a default value for a column if none is provided during insert

create table users (
    id int primary key,
    is_active Boolean DEFAULT true
);

alter table users
alter column is_active set DEFAULT true;


-- 5. PRIMARY KEY Constraint
-- Uniquely identifies each row. Must be NOT NULL and UNIQUE

create table users (
    id int primary key,
    name varchar(100)
);

alter table users 
add primary key (id);


-- 6. AUTO_INCREMENT
-- Used with primary key to automatically assign the next number

create table users (
    id int AUTO_INCREMENT primary key,
    name varchar(100)
);      -- each row gets the next available integer value in id

------------------------------------------------------

--      Summary Table

-- UNIQUE - Prevents duplicate values
-- NOT NULL - Ensures value is not NULL
-- CHECK - Restricts values using a condition
-- DEFAULT - Sets a default value
-- PRIMARY KEY - Uniquely identifies each row
-- AUTO_INCREMENT - Automatically generates unique numbers