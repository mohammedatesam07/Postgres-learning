-- ORDER BY sorts your query results in ascending (ASC, the default) or descending (DESC) order

SELECT name, price
FROM products
ORDER BY price ASC;

SELECT name, price
FROM products
ORDER BY price DESC; 

SELECT name, category, price
FROM products
ORDER BY category ASC, price DESC;