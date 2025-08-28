-- Self Join in MySQL

-- 1. It ia a regular join, but the table is joined with itself.
-- 2. This is useful when the rows in the table are related to each other.
-- 3. Use self JOIN when you need to join a table with itself.
-- 4. In referral-based relationships, store the referrer's id in the same table.
-- 5. Use aliases like a and b to differentiate the two instances of the same table.

--  Example
-- When users refer other users, and we store the ID of the person who referred them in the same users table.

alter table users
add column referred_by_id int;

update users set referred_by_id = 1 where id in (2, 3)  -- user 1 referred users 2 and 3
update users set referred_by_id = 2 where id = 4;
    -- user 2 referred user 4

-- Self JOIN
SELECT
a.id,
a.name as user_name,
b.name as referred_by
from users a 
inner join users b on a.referred_by = b.id;

-- a refers to the user being queried
-- b refers to the user who referred them

