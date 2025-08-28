-- MySQL Indexes

-- 1. Used to speed up data retrieval.
-- 2. They work like the index of the book - helping the database engine find rows faster, especially for searches, filters and joins.

--  Note
-- 1. It consume extra disk space
-- 2. It slow down INSERT, UPDATE and DELETE operations slightly (because the index must be updated)
-- 3. Use indexes only when query performance on large tables is a concern
-- 4. Avoid on columns that are rarely queried or always unique.

-- Viewing Indexes
show indexes from users;

-- Creating an Index
create index idx_email on users(email);

create index idx_gender_salary on users (gender, salary);

-- Usage
select * from users where email = 'example@example.com';

select * from users
where gender = 'Female' and salary > 70000;

-- Dropping an Index
drop index idx_email on users

------------------------------------------------------

-- 1. SHOW INDEXES - View current indexes on a table
-- 2. CREATE INDEX - Create single or multi-column indexes
-- 3. DROP INDEX - Remove an index
