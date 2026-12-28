-- ********* Only filtering *******
SELECT 
    id,
    title,
    status
FROM posts
WHERE status = 'published';

-- idx = index
-- posts = table name
-- status = column name
CREATE INDEX IF NOT EXISTS idx_posts_status ON posts(status);

-- ********** filtering and sorting (composite index) *********
SELECT 
    title,
    status,
    views
FROM posts
WHERE status = 'published'
ORDER BY views DESC;

CREATE INDEX IF NOT EXISTS idx_posts_status_views ON posts(status, views DESC);


-- *********** Foreign Keys *******************
SELECT
    title,
    status,
    views
FROM posts
WHERE user_id = (
    SELECT id 
    FROM users
    WHERE name = 'Rahul'
);

CREATE INDEX IF NOT EXISTS idx_posts_user_id ON posts(user_id);