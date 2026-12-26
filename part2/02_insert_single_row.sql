
INSERT INTO products(name, category, price, stock, sku, description)
VALUES ('laptop stand', 'electronics', 5000.00, 23, 'ELEC-KEY-002', 'laptop stand desc');

SELECT * FROM products WHERE sku = 'ELEC-KEY-002';