
INSERT INTO products(name, category, price, stock, sku, description)
VALUES 
('laptop stand 2', 'electronics', 50.00, 2, 'ELEC-LAP-100', 'laptop stand 2 desc'), 
('laptop stand 3', 'electronics', 200.00, 10, 'ELEC-LAP-101', 'laptop stand 3 desc'),
('laptop stand 4', 'electronics', 400.00, 21, 'ELEC-LAP-102', 'laptop stand 4 desc');


-- The IN operator checks if a column's value matches any value inside a given list, 
-- acting as a clean shortcut for writing multiple OR conditions.

SELECT name, category, price, stock, sku
FROM products 
WHERE sku IN ('ELEC-LAP-100', 'ELEC-LAP-101', 'ELEC-LAP-102');

