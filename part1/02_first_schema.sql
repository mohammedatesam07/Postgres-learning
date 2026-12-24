


-- • What a Schema is: Think of a database (postgresql_part1) as a house, and a schema as a room inside that house. By default, PostgreSQL puts all your tables into a room called public.
-- • Why create basics? Creating a basics schema lets you group all the tables for this lesson neatly together (e.g., basics.users, basics.orders) instead of cluttering the default public schema.
-- • IF NOT EXISTS: Prevents PostgreSQL from throwing an error if you run this .sql script multiple times—it simply skips the step if basics already exists.
CREATE SCHEMA IF NOT EXISTS basics;


-- What an Extension is: PostgreSQL comes with optional plug-ins called extensions 
-- that add extra functions not turned on by default.
CREATE EXTENSION IF NOT EXISTS pgcrypto;


-- Lists all the schema in db
SELECT schema_name 
FROM information_schema.schemata
ORDER BY schema_name