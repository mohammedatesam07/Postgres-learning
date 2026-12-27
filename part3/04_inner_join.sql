-- • INNER JOIN posts ON users.id = posts.user_id:
-- 	• Attaches rows from posts wherever a post's foreign key (posts.user_id) matches a user's primary key (users.id).
-- 	• Because it is an INNER JOIN, only matching pairs are returned—any user who hasn't written a post yet (like Rahul) is excluded from the results.

SELECT users.name AS author_name, posts.title AS post_title, posts.status, posts.views
FROM posts
INNER JOIN users 
    ON posts.user_id = users.id
WHERE posts.status = 'published'
ORDER BY posts.views DESC;