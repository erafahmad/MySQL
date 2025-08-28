-- Foreign Key in MySQL

-- A foreign key is a column that creates a link between two tables. It ensures that the value in one table must match a value in another table
-- This is used to maintain data integrity between related data.
-- 1. It connects tables and enforces valid references
-- 2. Can be created inline or with ALTER TABLE
-- 3. Can drop them by name


-- Create a table with a Foreign Key

-- user_id is a foreign key
-- It references the id column in the users table
-- This ensures that every address must be linked to a valid user.

create table addresses (
    id int auto_increment primary key,
    user_id int,
    street varchar(250),
    city varchar(100),
    state varchar(20),
    pincode varchar(10),
    constraint fk_user foreign key (user_id) references users(id)
);


-- Drop/Delete a Foreign Key (To drop a foreign key you should know its constraint name)
alter table addresses
drop foreign key fk_user;


-- Adding a Foreign Key
alter table addresses
add constraint fk_user foreign key (user_id) references users(id);


-- ON DELETE Action
-- It is used to control what happens when the parent row is deleted.
-- If you delete a user that has related addresses without ON DELETE, MySQL will throw error.

-- ON DELETE Options
-- 1. CASCADE - Deletes all related rows in child table
-- 2. SET NULL - Sets the foreign key to NULL in the child table
-- 3. RESTRICT - Prevents deletion of parent if child exists(default)

create table addresses (
    id int auto_increment primary key,
    user_id int,
    street varchar(250),
    city varchar(50),
    state varchar(20),
    pincode varchar(10),
    constraint fk_user foreign key (user_id) references users(id) on delete cascade
);

alter table addresses
add constraint fk_user foreign key (user_id) references users(id) on delete cascade

