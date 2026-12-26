-- NULL represents an unknown value rather than an actual piece of data, SQL treats any comparison 
-- like description = NULL or description != NULL as unknown (never true), returning zero rows.

-- don't use description = NULL
SELECT name, description
FROM products
WHERE description IS NULL;


SELECT name, category, is_active, description
FROM products
WHERE is_active = TRUE
AND description IS NOT NULL;