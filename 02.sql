USE tutorialdb;

DROP TABLE IF EXISTS people;

CREATE TABLE IF NOT EXISTS people (
	p_id INT PRIMARY KEY AUTO_INCREMENT,
    p_cpf CHAR(11) UNIQUE,
    p_firstname VARCHAR(255) NOT NULL,
    p_lastname VARCHAR(255) NOT NULL,
    p_age INT DEFAULT 21,
    p_height FLOAT,
    CONSTRAINT age_constraint CHECK (p_age >= 0 AND p_age < 200),
    CONSTRAINT name_constraint UNIQUE (p_firstname, p_lastname) # COMBINATION OF FIRST AND LASTNAME MAKES IT UNIQUE, SO CAN BE TWO GABRIEL BUT NOT TWO GABRIEL CHAVES
);

INSERT INTO people (p_cpf, p_firstname, p_lastname) VALUES (
    '00000000001',
    'gabriel',
    'chaves'
),(
    '00000000002',
    'gabriela',
    'chaves'
),(
    '00000000003',
    'gabrielo',
    'chaves'
);

SELECT * FROM people;
TRUNCATE TABLE people;

ALTER TABLE people ADD CONSTRAINT unique_lastname UNIQUE (p_lastname);