-- WHERE = runs before group by. aggregate func are not allowed.

-- GROUP BY = partitions row into buckets before computing aggregates
-- Rule: Every non-aggregated column in your SELECT must be listed in GROUP BY.

-- HAVING = runs after GROUP BY. It filters grouped buckets after aggregation using aggregate condition.

-- QUERY => find authors who have at least 2 'published' posts:

SELECT u.name AS author_name, COUNT(p.id) AS published_posts, SUM(p.views) AS total_views
FROM users u
INNER JOIN posts p
    ON u.id = p.user_id
WHERE p.status = 'published'
GROUP BY u.id, u.name 
HAVING COUNT(p.id)>=1;



-- Think of GROUP BY as sorting a deck of cards into separate piles based on matching labels, and then squishing each pile down into one single summary row.
-- Before GROUP BY (at the end of Step 2), PostgreSQL has individual rows—for example, two separate rows for Ananya and one row for Rahul:

-- u.id	u.name	p.id	p.title
-- u-1	Ananya	p-101	PostgreSQL Joins Explained
-- u-1	Ananya	p-102	Mastering Group By
-- u-2	Rahul	p-105	Intro to SQL

-- AI Mode reply for can elaborate from step 3? what group by does?Export to Sheets

-- What GROUP BY u.id, u.name Actually Does (In 3 Mini-Steps)


-- 1. Creates One "Pile" (Group) per Unique Combination

-- PostgreSQL looks at the columns you listed (u.id and u.name) and creates one distinct bucket for each unique pair:
-- • Pile 1 ('u-1', 'Ananya'): Holds both of Ananya's rows (p-101 and p-102).
-- • Pile 2 ('u-2', 'Rahul'): Holds Rahul's single row (p-105).

-- 2. Collapses Each Pile Into a Single Row

-- Instead of outputting 3 rows, PostgreSQL merges each pile so that 1 pile = 1 output row.

-- 3. Forces You to Summarize Any Leftover Columns

-- Once Ananya's 2 rows are squished into 1 row, PostgreSQL can no longer display a single p.title or p.id directly—because there are two different titles ('PostgreSQL Joins Explained' and 'Mastering Group By') inside that pile, and only one slot on the row!
-- To fit a pile of multiple rows into one single row, you must use an aggregate function to summarize the other columns:
-- • COUNT(p.id) counts how many items are in the pile → 2
-- • SUM(p.views) adds up all the views in the pile → 350
-- • STRING_AGG(p.title, ', ') glues all the titles in the pile together into one string → 'PostgreSQL Joins Explained, Mastering Group By'
-- (That is why SQL throws an error if you put a column like p.title in SELECT without either adding it to GROUP BY or wrapping it in an aggregate function like COUNT() or STRING_AGG().)
-- Would you like to test STRING_AGG(p.title, ', ') with GROUP BY to see how PostgreSQL combines multiple titles or tags into one text list per row?