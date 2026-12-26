

-- Returns all the cols

-- SELECT * FROM products;


-- SELECT name, price FROM products;


-- AS creates an alias—a temporary nickname for a column, 
-- expression, or table that only lasts for that single query

SELECT name AS product_name, price AS selling_price FROM products; 

-- You can give a table a short nickname so you don't repeat basics.products_basic everywhere:
SELECT p.name, p.price
FROM products AS p
WHERE p.price > 50;
