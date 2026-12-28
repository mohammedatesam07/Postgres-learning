-- a transaction is a bundle of one or more SQL commands executed as a single,
-- all-or-nothing unit of work—meaning either every step succeeds 
-- and saves permanently, or every step cancels out (ROLLBACK) as if nothing ever happened.


-- • BEGIN; (or BEGIN TRANSACTION;): Starts the transaction block. Changes made after this are only visible inside your current session until committed.
-- • COMMIT;: Saves all changes permanently to the database and makes them visible to other users.
-- • ROLLBACK;: Undoes every change made since BEGIN; and restores the database to its exact previous state.


BEGIN;

UPDATE posts
SET status = 'published'
WHERE title = 'Indexes for beginners'
    AND status = 'draft';

UPDATE posts
SET views = views + 50
WHERE title = 'Indexes for beginners';

SELECT title, status, views
FROM posts WHERE title = 'Indexes for beginners';

COMMIT;

