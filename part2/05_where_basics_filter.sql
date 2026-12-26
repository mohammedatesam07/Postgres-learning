-- WHERE filters rows before returning results (or before updating/deleting them), 
-- keeping only the rows that match a condition.

SELECT name, price
FROM products
WHERE price>1000;

SELECT name, is_active 
FROM products
WHERE is_active = FALSE;