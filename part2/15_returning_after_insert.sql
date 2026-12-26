-- RETURNING is a clause you tack onto the end of an INSERT, UPDATE, or DELETE statement to immediately output the affected rows—
-- saving you from running a second SELECT query.


INSERT INTO products(name, category, price, stock, sku, description)
VALUES('web camera', 'electronics', 200.12, 19, 'ELEC-WEB-007', 'webcamera desc')
RETURNING id, name, category, price, created_at;

UPDATE products
SET stock = stock + 10
WHERE sku = 'ELEC-WEB-007'
RETURNING id, name, stock;


DELETE FROM products
WHERE sku = 'ELEC-WEB-007'
RETURNING id, name, sku;

SELECT name, sku
FROM products
WHERE sku = 'ELEC-WEB-007';