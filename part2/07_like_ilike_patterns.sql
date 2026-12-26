
-- % = Zero, one, or many characters of any kind
-- _ = Exactly one single character


-- LIKE (Case-sensitive): 'Laptop' matches 'Laptop', but not 'laptop' or 'LAPTOP'
SELECT name, price
FROM products
WHERE name LIKE 'Wireless%';

-- ILIKE (Case-insensitive): 'laptop' matches 'Laptop', 'LAPTOP', and 'laptop'
SELECT name, category, price
FROM products
WHERE name ILIKE '%desk%';

