-- MySQL Transactions and AutoCommit

-- 1. By default, MySQL operates in AutoCommit mode.
-- 2. Every SQL statement is treated as a transaction and is committed automatically.
-- 3. You can turn AutoCommit off and manage transactions manually.

-- Disabling AutoCommit
set AutoCommit = 0;

-- Enabling AutoCommit
set AutoCommit = 1;


-- COMMIT
-- 1. Save changes to the Database
-- 2. Once changes have been done, ypu can use COMMIT command to save those changes
-- 3. It saves all the changes made since the last COMMIT or ROLLBACK. After this point, changes become permanent.

-- To commit a transaction
commit;


-- ROLLBACK
-- 1. Revert changes to the last safe point
-- 2. If there is any error or you don't want to save your changes, you can ROLLBACK the transaction to its previous state.
-- 3. It undoes all changes since the last COMMIT or ROLLBACK

-- To rollback a transaction
rollback;

------------------------------------------------------

--  Workflow
-- 1. Turn off AutoCommit
-- 2. Make changes
-- 3. Decide whether to commit or rollback

-- Use commit when you want to make changes permanently.
-- Use rollback to discard changes if something goes wrong.
-- Consider disabling AutoCommit when performing complex updates to avoid saving partial or incorrect data.

