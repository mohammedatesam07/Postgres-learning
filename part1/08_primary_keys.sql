DROP TABLE IF EXISTS basics.sales;


-- Two Rules a Primary Key Always Enforces
-- 1. Unique: No two rows can have the same primary key value.
-- 2. Not NULL: Every row must have a primary key value

CREATE TABLE basics.sales(
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    price NUMERIC(10,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO basics.sales(title,price)
VALUES 
('sale 1', 200),
('sale 2', 500);

SELECT * FROM basics.sales WHERE id = 2;



-- Why It Matters in Practice

-- • Safe updates and deletes: UPDATE basics.students SET age = 21 WHERE id = 1; targets one exact student instead of risking accidental edits to multiple rows.
-- • Table relationships (FOREIGN KEY): Other tables point to a primary key to link data together (for example, an orders table storing student_id referencing students.id).
-- • Automatic indexing: PostgreSQL creates a unique index on the primary key automatically, making lookups by id fast.
