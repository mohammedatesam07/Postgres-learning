CREATE EXTENSION IF NOT EXISTS pgcrypto;

DROP TABLE IF EXISTS post_tags;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS posts;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS users;


CREATE TABLE users(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    name TEXT NOT NULL
);

-- • Parent (Referenced) Table: The table being pointed to (e.g., users).
-- • Child (Referencing) Table: The table holding the foreign key column (e.g., posts).

CREATE TABLE posts(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID NOT NULL REFERENCES users(id),

    title TEXT NOT NULL,

    status TEXT NOT NULL DEFAULT 'draft'
        CHECK (status IN ('draft', 'published')),

    views INTEGER NOT NULL DEFAULT 0 CHECK (views>=0)
);

CREATE TABLE comments(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    post_id UUID NOT NULL REFERENCES posts(id),

    body TEXT NOT NULL
);

CREATE TABLE tags(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    name TEXT NOT NULL UNIQUE
);

-- post_tags acts as a bridge (junction) table that breaks one complex Many-to-Many relationship 
-- into two simple One-to-Many relationships
-- 1. If you put tag_id inside posts: Each post row only has one tag_id slot—so a post could only ever have one tag (breaking the "one post can have many tags" requirement).
-- 2. If you put post_id inside tags: Each tag row only has one post_id slot—so a tag like 'postgresql' could only ever belong to one post (breaking the "one tag can be used on many posts" requirement)
-- its PRIMARY KEY (post_id, tag_id) guarantees you can't accidentally attach #postgres to Post 1 twice.

CREATE TABLE post_tags(
    post_id UUID NOT NULL REFERENCES posts(id),
    tag_id UUID NOT NULL REFERENCES tags(id),

    PRIMARY KEY (post_id, tag_id)
);


INSERT INTO users(name)
VALUES ('Ananya'), ('Rahul');


-- ******** Inserting Posts data **********

-- SELECT id, 'PostgreSQL Joins Explained', 'published', 100 FROM users WHERE name = 'Ananya': Finds Ananya's row in users and 
-- builds a virtual row containing her UUID alongside your hardcoded post details.
-- INSERT INTO posts(user_id, title, status, views): Maps those four selected values straight into the posts table (while PostgreSQL auto-generates the post's own id).

INSERT INTO posts(user_id, title, status, views)
SELECT id, 'PostgreSQL Joins Explained', 'published', 100
FROM users
WHERE name = 'Ananya';

INSERT INTO posts(user_id, title, status, views)
SELECT id, 'Indexes for beginners', 'draft', 40
FROM users
WHERE name = 'Ananya';

INSERT INTO posts(user_id, title, status, views)
SELECT id, 'Backend APIs with PostgreSQL', 'published', 180
FROM users
WHERE name = 'Rahul';


-- ******** Inserting comments data **********

INSERT INTO comments(post_id, body)
SELECT id, 'Very clear explanation'
FROM posts
WHERE title = 'PostgreSQL Joins Explained';

INSERT INTO comments(post_id, body)
SELECT id, 'Please add more examples.'
FROM posts
WHERE title = 'Backend APIs with PostgreSQL';


-- ******** Inserting tags data **********

INSERT INTO tags(name)
VALUES ('sql'), ('backend');

-- ******** Inserting post-tags data **********

INSERT INTO post_tags(post_id, tag_id)
SELECT p.id, t.id 
FROM posts p, tags t 
WHERE p.title = 'PostgreSQL Joins Explained'
AND t.name = 'sql';

INSERT INTO post_tags(post_id, tag_id)
SELECT p.id, t.id 
FROM posts p, tags t 
WHERE p.title = 'Indexes for beginners'
AND t.name = 'sql';

INSERT INTO post_tags(post_id, tag_id)
SELECT p.id, t.id 
FROM posts p, tags t 
WHERE p.title = 'Backend APIs with PostgreSQL'
AND t.name = 'backend';

SELECT 'Part 3 reduced database reset and sample data inserted successfully.' AS message;