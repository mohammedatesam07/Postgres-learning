-- A foreign key is a column (or group of columns) in one table that points to the 
-- PRIMARY KEY (or a UNIQUE column) of another table


-- What a Foreign Key Protects You From (Referential Integrity)

-- 1. Blocks "Orphan" Records on INSERT / UPDATE:
-- PostgreSQL will reject a new post if its user_id does not exist in users. You can never end up with a post belonging to a nonexistent user.
-- 2. Prevents Accidental Deletion of Parent Rows:
-- By default (ON DELETE RESTRICT / NO ACTION), PostgreSQL blocks deleting a user from users if they still have posts in posts—preventing broken references.


SELECT id, name
FROM users;

SELECT id, user_id, title
FROM posts;