-- LIMIT caps how many rows a query returns, 
-- OFFSET skips a set number of rows first, 
-- and together they form basic pagination

SELECT name, price
FROM products
ORDER BY price DESC
LIMIT 5;


-- pagination formula = (page Number - 1) * limit

-- page 1 => (1 - 1) * 5 = 0 offset
SELECT name, price
FROM products
ORDER BY name ASC
LIMIT 5 OFFSET 0;

-- page 2 => (2 - 1) * 5 = 5 offset
SELECT name, price
FROM products
ORDER BY name ASC
LIMIT 5 OFFSET 5;