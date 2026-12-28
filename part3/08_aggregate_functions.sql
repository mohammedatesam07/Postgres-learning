-- Aggregate functions take multiple rows of data and collapse them into a single summary value—such as counting rows, adding up numbers, or finding an average.

-- The 5 Most Common Aggregate Functions

-- • COUNT(*) / COUNT(col): Counts how many rows exist (COUNT(*) counts every row, while COUNT(col) ignores NULL values).
-- • SUM(col): Adds up all numeric values in a column.
-- • AVG(col): Calculates the average (mean) of numeric values, ignoring NULLs.
-- • MIN(col): Finds the smallest value (lowest number, earliest date, or first alphabetically).
-- • MAX(col): Finds the largest value (highest number, latest date, or last alphabetically).

SELECT 
    COUNT(*) AS total_posts,
    COUNT(*) FILTER (WHERE status = 'published') AS published_posts,
    SUM(views) AS total_views,
    ROUND(AVG(views),2) AS average_views,
    MIN(views) AS lowest_views,
    MAX(views) AS highest_views
FROM posts;


