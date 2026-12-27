-- A one-to-many (1:N) relationship means one row in a parent table can match many rows in a child table, 
-- while each row in the child table belongs to only one row in the parent table. 

-- users = parent table
-- posts = child table

-- One user → many posts: Ananya can write 10 posts, Rahul can write 2 posts, 
-- and a new user can write 0—but any single post has only one user_id author.


-- • INNER JOIN posts ON users.id = posts.user_id:
-- 	• Attaches rows from posts wherever a post's foreign key (posts.user_id) matches a user's primary key (users.id).
-- 	• Because it is an INNER JOIN, only matching pairs are returned—any user who hasn't written a post yet (like Rahul) is excluded from the results.


SELECT users.name AS author_name, posts.title AS post_title, posts.status
FROM users
INNER JOIN posts
    ON users.id = posts.user_id
ORDER BY users.name, posts.title;




-- using a comma in FROM users u, posts p with WHERE u.id = p.user_id is the older implicit join syntax

-- SELECT u.name as author_name, p.title as post_title, p.status
-- FROM users u, posts p
-- WHERE u.id = p.user_id
-- ORDER BY u.name, p.title;