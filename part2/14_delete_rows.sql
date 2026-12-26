
-- INSERT INTO products(name, category, price, stock, sku, description)
-- VALUES('temp product', 'electronics', 232.12, 46, 'ELEC-TEMP-013', 'Electronic prod');

SELECT name, category, sku
FROM products
WHERE sku = 'ELEC-TEMP-013';

DELETE FROM products
WHERE sku = 'ELEC-TEMP-013';

SELECT name, category, sku
FROM products
WHERE sku = 'ELEC-TEMP-013';