-- Primary Key in MySQL

-- A primary key is a constraint in SQL that uniquely identifies each row in a table. It is one of the most important concepts in database design.
-- 1. Must be unique
-- 2. Cannot be NULL
-- 3. Is used to identify rows ina table
-- 4. Can be a single column or a combination of columns
-- 5. Each table can have only one primary key
-- 6. Primary Key is often used with the AUTO_INCREMENT attribute to automatically generate unique values for new rows.

-- Example
create table users (
    id int auto_increment primary key,
    name varchar(100)
);

-- Drop/Delete a primary key
alter table users drop primary key;
