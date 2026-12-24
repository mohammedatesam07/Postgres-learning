-- NOT NULL, UNIQUE, CHECK, PRIMARY KEY, and FOREIGN KEY

DROP TABLE basics.accounts;

CREATE TABLE basics.accounts(
    id SERIAL PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT true,
    age INTEGER CHECK (age>=18),
    created_at TIMESTAMP DEFAULT NOW()
)

INSERT INTO basics.accounts(full_name, email, age)
VALUES ('atesam', 'atesam101@gmail.com', 11);