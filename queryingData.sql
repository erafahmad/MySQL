-- Querying Data is MySQL using SELECT
-- ( table_name = users )

-- Basic Syntax
select column1, column2 from table_name;

-- Filtering Rows with WHERE
-- Equal to
select * from users where gender = 'Male';

-- Not Equal to 
select * from users where gender != 'Female';
select * from users where gender <> 'Female';

-- Greater than/ Less than
select * from users where date_of_birth < '1995-01-01';
select * from users where id > 10;

-- Greater than or equal/ Less than or equal
select * from users where id >= 5;
select * from users where id <= 20;


-- Working with Null
select * from users where date_of_birth is null;
select * from users where date_of_birth is not null;


-- Working with Between
select * from users where date_of_birth between '1990-01-01' and '2000-12-31';


-- Working with In
select * from users where gender in ('Male', 'Other');


-- Working with Like (Pattern Matching)
select * from users where name like 'A%';   -- starts with a 
select * from users where name like '%a';   -- ends with a
select * from users where name like '%an%';     -- contains 'li'


-- Working with AND/OR
select * from users where gender = 'Female' and date_of_birth > '1990-01-01';
select * from users where gender = 'Male' or gender = 'Other';


-- Working with Order by 
-- asc = ascending
-- desc = descending
select * from users order by date_of_birth asc;
select * from users order by name desc;


-- Working with Limit
select * from users limit 5;    -- top 5 rows
select * from users limit 10 offset 5;    -- skip first 5 rows, then get next 10
select * from users limit 5, 10;    -- get 10 rows starting from the 6th row (same as above)
select * from users order by created_at desc limit 10;


