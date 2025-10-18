/*
	Chapter3: Data Manipulation Language (DML)
*/

SELECT *
FROM customers;

CREATE TABLE persons (
	id INT NOT NULL,
	person_name VARCHAR(25) NOT NULL,
	birth_date DATE,
	phone VARCHAR(25) NOT NULL,
	CONSTRAINT pk_person PRIMARY KEY (id)
);

INSERT INTO customers
	(id, first_name, country, score)
VALUES
	(6, 'Osama', 'Egypt', NULL),
	(7, 'Ahmed', NULL, 100);

SELECT *
FROM customers;
SELECT *
FROM persons;

-- Insert data from 'customer' into 'persons'.
INSERT INTO persons
SELECT 
	id,
	first_name,
	NULL,
	'Unknown'
FROM customers;

-- Change the country of Ahmed to NULL.
UPDATE
	customers
SET
	country = NULL
WHERE
	id = 7;

/*
	Change the score of customer 5 to 100
	and update the country to UK.
*/
UPDATE
	customers
SET
	score = 100,
	country = 'UK'
WHERE
	id = 5;
	
SELECT
	*
FROM
	customers
WHERE
	id = 5;

/*
	Update all customers with a NULL score
	by setting their score to 0.
*/
UPDATE
	customers
SET
	score = 0
WHERE
	score IS NULL;

SELECT
	*
FROM
	customers;

-- Delete all customers with an ID greater than 5.
DELETE FROM
	customers
WHERE
	id > 5;

SELECT
	*
FROM
	customers;

-- Delete all data from table persons
DELETE FROM
	persons;

TRUNCATE TABLE
	persons;



