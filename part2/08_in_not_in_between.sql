
-- IN (...)	Matches any item in a list
-- col = a OR col = b OR col = c
SELECT name, category, price
FROM products
WHERE category IN ('stationery', 'furniture');


-- NOT IN (...)	Matches none of the items in a list
SELECT name, category
FROM products
WHERE category NOT IN ('electronics', 'furniture');


-- BETWEEN x AND y	Matches values inside an inclusive range
-- col >= x AND col <= y
SELECT name, price
FROM products
WHERE price BETWEEN 100 AND 2000;