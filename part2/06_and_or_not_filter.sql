
-- AND
SELECT name, category, price
FROM products
WHERE category = 'electronics'
AND price>1000;


-- OR
SELECT name, category, price
FROM products
WHERE category = 'electronics' OR category = 'furniture';


-- NOT
SELECT name, category
FROM products
WHERE NOT category = 'electronics';


SELECT name, category, price, stock
FROM products
WHERE (category = 'electronics' OR category = 'furniture') AND stock > 0;