-- Create a Database

create database eraf;

-- Create a Table

create table ahmad (
    id int auto_increment primary key,
    name varchar(100) not null,
    email varchar(100) unique not null,
    gender enum('Male', 'Female', 'Other'),
    date_of_birth date,
    created_at timestamp default current_timestamp
);

-- Drop/ Delete Database

drop database ahmad;


-- Working with Tables in MySQL
-- Selecting data from a Table
-- Select All Columns 
select * from ahmad;

-- Select Specific Columns
select name, email from ahmad;

-- Renaming a Table
rename table eraf to mantasha;

rename table mantasha to eraf;


-- Altering a Table
-- Add a Column
Alter table ahmad add column is_active boolean default true;

-- Drop/ Delete a Column
Alter table users drop column is_active

-- Modify a column type
alter table users modify column name varchar(150);


-- Move a Column to the First Position
-- To move a column to the first position
alter table users modify column email varchar(100) first;

-- To move a column after another column
alter table users modify column gender enum('Male', 'Female', 'Other') after name;


-- Inserting Data into MySQL Tables 
-- Insert Without Specifying Column Names
insert into users VALUES
(1, 'Alice', 'alice@example', 'Female', '1995-05-14', default);

-- Insert by Specifying Column Names
insert into users (name, email, gender, date_of_birth) VALUES
('bob', 'bob@example.com', 'Male', '1990-11-23');

-- for multiple rows
insert into users (name, email, gender, date_of_birth) VALUES
('Bob', 'bob@example.com', 'Male', '1990-11-23'),
('Charlie', 'charlie@example.com', 'Other', '1988-02-17');

-- Insert Multiple Rows at Once
insert into users (name, email, gender, date_of_birth) VALUES
('Charlie', 'charlie@example.com', 'Other', '1990-02-17'),
('David', 'david@example.com', 'Male', '2000-08-09'),
('Eva', 'eva@example.com', 'Female', '1993-12-30');

