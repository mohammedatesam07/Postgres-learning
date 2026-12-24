DROP TABLE basics.students;

CREATE TABLE basics.students(

    -- • SERIAL: Automatically generates an incrementing whole number (1, 2, 3, etc.) every time a new row is added. You do not provide this value during an INSERT.
    -- • PRIMARY KEY: Uniquely identifies each row. It automatically enforces that the id cannot be empty (NULL) and cannot have duplicates.
    id SERIAL PRIMARY KEY,


    name TEXT NOT NULL,

    -- UNIQUE: Prevents two students from registering with the exact same email address.
    email TEXT NOT NULL UNIQUE,

    -- CHECK (age>=18): A validation rule that blocks any row where age is under 18.
    age INTEGER CHECK (age>=18),

    • TIMESTAMP: Stores both the date and time.
    -- • DEFAULT NOW(): If you don't specify a timestamp when inserting a row, 
    -- PostgreSQL automatically fills it in with the exact current date and time.
    created_at TIMESTAMP DEFAULT NOW() 
);

INSERT INTO basics.students (name, email, age)
VALUES ('Atesam', 'atesam101@gmail.com', 20),
('Faizan', 'faiz123@gmail.com', 22);

