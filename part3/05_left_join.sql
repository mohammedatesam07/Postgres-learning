-- LEFT JOIN returns every row from the left table, plus matching rows from the right table—
-- filling unmatched right-side columns with NULL instead of dropping the row.

-- Using your blog schema, FROM users LEFT JOIN posts ON users.id = posts.user_id keeps Rahul (even with 0 posts, showing NULL for title), 
-- whereas an INNER JOIN would hide him.


SELECT posts.title AS post_title, comments.body AS comment_body
FROM posts
LEFT JOIN comments
    ON posts.id = comments.post_id
ORDER BY posts.title;