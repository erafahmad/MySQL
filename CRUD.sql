-- CRUD operations in MYSQL
-- (table_name = users)

-- UPDATE - Modifying Existing Data
-- Basic Syntax
update table_name
set column1 = value1,
    column2 = value2
where condition;

-- Update One Column
update users
set name = 'Alicia'
where id = 1;

-- Update Multiple Columns 
update users
set name = 'Robert', email = 'robert@example.com'
where id = 2;

-- Without where clause (Do Not use it will update the whole row in the table)
update users 
set gender = 'Other';


-- DELETE - Removing Data from a Table
-- Basic Syntax
delete from table_name
where condition;

-- Delete one Row
delete from users
where id = 3;

-- Delete multiple Rows
delete from users
where gender = 'Other';

-- Delete All Rows (but keep table structure)
delete from users;

-- Delete/ Drop the Entire table (removes the table structure and all data permanently)
drop table users;



