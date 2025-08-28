-- MySQL Triggers

-- Trigger is a special kind of stored program that is automatically executed (triggered) when a specific event occurs in a table - such as INSERT, DELETE or UPDATE.

-- Triggers are used for :
-- 1. Logging changes
-- 2. Enforcing additional business rules
-- 3. Automatically updating related data

-- Basic Trigger Structure
create trigger trigger_name
after insert on table_name
for each row
begin
    -- SQL Statements
end;

-- Create the Log Table
create table user_log(
    id int auto_increment primary key,
    user_id int,
    name varchar(100),
    created_on timestamp default current_timestamp
);

-- Create the Trigger
delimiter$$

create trigger AddUser
after insert on user_log
for each row
begin   
    insert into user_log (user_id, name)
    values (new.id, new.name);
end$$

delimiter;

-- Test the Trigger
call AddUser ('12', 'Ritika Jain');

-- Dropping a Trigger
drop trigger if exists AddUser;

------------------------------------------------------

-- 1. NEW.column - Refers to the new row (for INSERT, UPDATE)
-- 2. OLD.column - Refers to the old row (for UPDATE, DELETE)
-- 3. FOR EACH ROW - Executes for each affected row
