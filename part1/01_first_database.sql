
-- deletes the db 
DROP DATABASE IF EXISTS postgresql_part1;

-- create new db inside our postgre server
CREATE DATABASE postgresql_part1;


-- • psql: Launches PostgreSQL's built-in interactive terminal client.
-- • -U postgres (User): Logs in using the username postgres (the default superuser/admin account created when you install PostgreSQL).
-- • -d postgres (Database): Connects to the default maintenance database named postgres. (You connect to this default database first because you need to be connected somewhere in order to run DROP DATABASE or CREATE DATABASE for your new postgresql_part1 database).
-- • -f part1/01_first_database.sql (File): Tells psql to read and run the SQL commands from that specific file path instead of waiting for you to type commands manually, and then exit automatically once finished.