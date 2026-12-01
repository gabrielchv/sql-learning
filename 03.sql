USE tutorialdb;

DROP TABLE IF EXISTS people;

CREATE TABLE IF NOT EXISTS people (
	p_id INT PRIMARY KEY AUTO_INCREMENT,
    p_name VARCHAR(255),
    p_age INT,
    p_height FLOAT,
    p_gender ENUM('male', 'female')
);

INSERT INTO people (p_name, p_age, p_height, p_gender) VALUES
('MIKE', 55, 188, 'male'),
('EDUARD', 35, 168, 'male'),
('JULIA', 18, NULL, 'female'),
('PEDRO', 27, 186, 'male'),
('JAQUE', 28, 168, 'female'),
('GABRIEL', 22, 178, 'male');

SELECT DISTINCT p_name, p_height FROM people;
SELECT DISTINCT p_height FROM people;
SELECT DISTINCT p_gender FROM people;

SELECT * FROM people
WHERE p_age IN (22, 27);
SELECT p_name AS "Name" FROM people
WHERE p_name LIKE 'G%'; # STARTS WITH G
SELECT SUM(p_age) FROM people; #CAN BE MIN, MAX, COUNT AND AVG (AVERAGE)

SELECT AVG(p_height) FROM people
GROUP BY p_gender;

SELECT p_gender, p_age, AVG(p_height) FROM people
GROUP BY p_gender, p_age; # YOU EITHER HAVE TO GROUP BY THE ATTRIBUTES THAT YOU ARE SHOWING OR YOU HAVE TO USE AN AGGREGATE FUNCTION (AVG, ETC...)

SELECT * FROM people
ORDER BY p_age ASC
LIMIT 5; # CAN BE DESC