-- Stored Procedure in MySQL

-- A stored procedure is a saved SQL block which are stored in the database, that can be executed later.
-- It is useful when you want to encapsulate logic that can be reused multiple times - like queries, updates or conditional operations.

-- Delimiter
-- When defining stored procedure, we use ; inside the procedure, this can confuse MySQL. To avoid this we temporarily change the delimiter ($$ or //) while creating the procedure.

-- Creating Procedure
delimiter $$
create procedure my_name()
begin
    -- SQL Statements
end$$
delimiter;

-- Creating Procedure (with Input Parameters)
delimiter $$

create procedure AddUser(
    in p_name varchar(100),
    in p_email varchar(100),
    in p_gender enum('Male', 'Female', 'Other'),
    in p_dob date,
    in p_salary int
)
begin 
    insert into users (name, email, gender, date_of_birth, salary)
    values (p_name, p_email, p_gender, p_dob, p_salary);
end$$

delimiter;

-- Calling a Procedure
call AddUser('Kiran Sharma', 'kiran@example.com', 'Female', '1994-06-15', 72000);

-- Viewing a Procedure
show procedure status where db = 'users';

-- Dropping a Procedure
drop procedure if exists AddUser;



