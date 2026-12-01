USE tutorialdb;

DROP TABLE IF EXISTS people;

CREATE TABLE IF NOT EXISTS people (
	p_id INTEGER PRIMARY KEY AUTO_INCREMENT,
    p_name VARCHAR(255),
    p_age INTEGER,
    p_height FLOAT,
    p_gender ENUM('male', 'female')
);

CREATE TABLE IF NOT EXISTS things (
	t_id INTEGER PRIMARY KEY AUTO_INCREMENT,
    t_name VARCHAR(255) NOT NULL,
    t_description VARCHAR(255),
	t_owner INTEGER, # UNIQUE can be used here so people can only own one thing
    FOREIGN KEY (t_owner) REFERENCES people (p_id)
);

CREATE TABLE IF NOT EXISTS ownership ( # needed for n:m relationship
	o_owner INTEGER,
    o_thing INTEGER,
    PRIMARY KEY (o_owner, o_thing),
    FOREIGN KEY (o_owner) REFERENCES people (p_id),
    FOREIGN KEY (o_thing) REFERENCES things (t_id)
);

CREATE TABLE IF NOT EXISTS friendship (
	f_friend1 INTEGER,
    f_friend2 INTEGER,
    PRIMARY KEY (f_friend1, f_friend2),
    FOREIGN KEY (f_friend1) REFERENCES people (p_id),
    FOREIGN KEY (f_friend2) REFERENCES people (p_id)
);

-- Populate 'people' table
INSERT INTO people (p_name, p_age, p_height, p_gender) VALUES
('Alice Smith', 28, 1.65, 'female'),
('Bob Jones', 34, 1.82, 'male'),
('Charlie Brown', 22, 1.75, 'male'),
('Diana Prince', 31, 1.78, 'female'),
('Mark Nonowner', 22, 1.62, 'male');

-- Populate 'things' table
-- (Matches the 1:N relationship layout if utilizing t_owner, or just standalone items)
INSERT INTO things (t_name, t_description, t_owner) VALUES
('Leather Notebook', 'A brown A5 leather-bound journal', 1),
('Wireless Mouse', 'Ergonomic 2.4GHz black mouse', 2),
('Mechanical Keyboard', 'RGB backlit with blue switches', NULL),
('Mountain Bike', '21-speed silver all-terrain bicycle', 4),
('Coffee Mug', 'Ceramic mug with a minimalist design', 1);

-- Populate 'ownership' table
-- (Fulfills the N:M relationship layout linking people and things)
INSERT INTO ownership (o_owner, o_thing) VALUES
(1, 1), -- Alice owns the Leather Notebook
(1, 5), -- Alice also owns the Coffee Mug
(2, 2), -- Bob owns the Wireless Mouse
(2, 3), -- Bob owns the Mechanical Keyboard
(3, 3), -- Charlie also shares/owns the Mechanical Keyboard
(4, 4); -- Diana owns the Mountain Bike

-- Populate 'friendship' table
INSERT INTO friendship (f_friend1, f_friend2) VALUES
(1, 2), -- Alice and Bob are friends
(1, 3), -- Alice and Charlie are friends
(2, 3), -- Bob and Charlie are friends
(3, 4), -- Charlie and Diana are friends
(4, 5); -- Diana and Mark are friends

SELECT p_name, t_name FROM people JOIN things ON people.p_id = things.t_owner;

SELECT p1.p_name as PERSON1, p2.p_name as PERSON2, t.t_name as THING FROM ownership o1
JOIN ownership o2 ON o1.o_thing = o2.o_thing AND o1.o_owner <> o2.o_owner
JOIN people p1 ON p1.p_id = o1.o_owner
JOIN people p2 ON p2.p_id = o2.o_owner
JOIN things t ON t.t_id = o1.o_thing AND t.t_id = o2.o_thing;

SELECT p1.p_name as PERSON1, p2.p_name as PERSON2 from friendship
JOIN people p1 ON friendship.f_friend1 = p1.p_id
JOIN people p2 ON friendship.f_friend2 = p2.p_id;

SELECT people.p_name, things.t_name FROM people LEFT JOIN things ON things.t_owner = people.p_id
UNION # UNION ALL, INTERSECT
SELECT people.p_name, things.t_name FROM people RIGHT JOIN things ON things.t_owner = people.p_id;

