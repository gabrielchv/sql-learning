SHOW DATABASES;

CREATE DATABASE IF NOT EXISTS tutorialdb;

USE tutorialdb;

SHOW TABLES;

CREATE TABLE IF NOT EXISTS people (
	p_id INTEGER PRIMARY KEY,
    p_name VARCHAR(255),
    p_age INT,
    p_height FLOAT
);

SELECT * FROM people;

INSERT INTO people (p_id, p_name) VALUES (2, 'MIKE');

INSERT INTO people VALUES 
(3, 'pedro', 27, 186),
(4, 'jaque', 27, 170),
(5, 'giovanni', 23, 172),
(6, 'luiz', 25, 174);

SELECT p_id FROM people 
WHERE p_name = 'MIKE' AND p_age > 10 AND p_age;

SELECT p_id FROM people 
WHERE p_height > 160 OR p_age > 10;

SELECT p_id FROM people 
WHERE p_age IS NULL;

DELETE FROM people WHERE p_name = 'MIKE' AND p_id > 0;

SET SQL_SAFE_UPDATES = 0; # REMOVES NEED TO ADD PK TO MODIFY OR DELETE

UPDATE people SET p_age = 22, p_height = 176 WHERE p_name = 'gabriel' AND p_id = 1;

INSERT INTO people VALUES (7, "eduardo", 30, 177.7);

ALTER TABLE people MODIFY COLUMN p_height INT;
ALTER TABLE people RENAME COLUMN p_height TO p_size;

ALTER TABLE people ADD COLUMN p_weight FLOAT;
ALTER TABLE people DROP COLUMN p_weight; # REMOVES THE TABLE AND THE DATA
TRUNCATE TABLE people; # REMOVES ONLY THE DATA
DROP TABLE IF EXISTS people; 
