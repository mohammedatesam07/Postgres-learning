
DROP TABLE IF EXISTS basics.products_basic;

CREATE TABLE basics.products_basic(
    id SERIAL PRIMARY KEY,

    -- VARCHAR(100) (for name): Variable-length text with a strict maximum limit of 100 characters, If you try to insert a name with 101 characters, 
    -- PostgreSQL will reject it with an error.
    name VARCHAR(100) NOT NULL,

    -- TEXT (for description): Variable-length text with no character limit (up to 1 GB)
    description TEXT,

    -- INTEGER (for stock): A standard 4-byte whole number
    stock INTEGER DEFAULT 0,

    -- BIGINT (for total_views): An 8-byte whole number for values
    total_views BIGINT DEFAULT 0,

    -- • NUMERIC(10,2) (for price): An exact decimal number designed for money.
	-- • 10 (precision) = maximum total digits allowed (both before and after the decimal point).
	-- • 2 (scale) = exact number of digits stored after the decimal point (e.g., up to 99999999.99).
    price NUMERIC(10,2),

    is_active BOOLEAN DEFAULT true
);


INSERT INTO basics.products_basic(name, description, stock, total_views, price, is_active )
VALUES (
    'product 1',
    'product desc',
    100,
    1200,
    29327.11,
    true
), (
    'product 2',
    'pro desc',
    200,
    7200,
    10327.11,
    false
);


SELECT * FROM basics.products_basic;

SELECT id, name, price, is_active 
FROM basics.products_basic
WHERE is_active; 