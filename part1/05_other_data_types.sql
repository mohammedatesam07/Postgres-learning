
DROP TABLE IF EXISTS basics.app_events;

CREATE TABLE basics.app_events(

    -- UUID: Stores a 128-bit Universally Unique Identifier (like 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11') instead of sequential numbers (1, 2, 3).
    -- DEFAULT gen_random_uuid(): Automatically generates a brand-new random v4 UUID whenever you insert a row
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),


    event_name TEXT NOT NULL,

    -- JSONB ("JSON Binary"): Stores structured JSON key-value data in an optimized binary format that is fast to query and index.
    -- DEFAULT '{}'::jsonb: If you don't pass any metadata, it defaults to an empty JSON object {} instead of NULL. The ::jsonb syntax explicitly casts the empty string '{}' into the JSONB data type.
    metadata JSONB DEFAULT '{}'::jsonb,

    created_at TIMESTAMP DEFAULT NOW()
);


INSERT INTO basics.app_events(event_name, metadata)
VALUES 
(
    'sign_up',
    '{"browser": "chrome"}'
),
(
    'sign_in',
    '{"user": "Atesam"}'
);

-- SELECT metadata FROM basics.app_events;


-- • metadata ->> 'browser': Looks inside the metadata JSONB object for the key 'browser' and extracts its value as plain TEXT.
-- • AS browser: Gives that extracted output column a clean alias name (browser)
-- The ? operator is a JSONB "key exists" check. It returns true only if 'browser' exists as a top-level key inside metadata (even if its value is null or empty)
SELECT event_name, metadata ->> 'browser' AS browser
FROM basics.app_events 
WHERE metadata ? 'browser';