-- Null = Unknown or missing. No value was ever provided
-- Empty = A value exists, and it has zero characters/items.
-- Zero = A real numeric value. An actual measured quantity of zero.

DROP TABLE basics.value_examples;

CREATE TABLE basics.value_examples(
    id SERIAL PRIMARY KEY,
    nickname TEXT,
    bio TEXT,
    score INTEGER
);

INSERT INTO basics.value_examples(nickname, bio, score)
VALUES(null, 'learning postgres', 10),
('', 'empty nickname', 20),
('Atesam', '',0),
('John', null, null);


SELECT * FROM basics.value_examples WHERE nickname IS NOT null;
SELECT * FROM basics.value_examples WHERE nickname = '';
SELECT * FROM basics.value_examples WHERE score = 0;
