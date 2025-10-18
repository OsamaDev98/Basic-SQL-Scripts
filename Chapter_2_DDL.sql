/*
	Chapter_2: Data Definition Language (DDL)
*/


/*
	Create a nre table called persons
	with columns: id, person_name, birth_date, and phone.
*/
CREATE TABLE persons (
	id int NOT NULL,
	person_name VARCHAR(50) NOT NULL,
	birth_date DATE,
	phone VARCHAR(50) NOT NULL,
	CONSTRAINT pk_persons PRIMARY KEY (id)
);

SELECT *
FROM persons;

-- Add a new column called email to the persons table.
ALTER TABLE persons
ADD email VARCHAR(50) NOT NULL;

SELECT *
FROM persons;

-- Remove the column phone from the persons table.
ALTER TABLE persons
DROP COLUMN phone;

SELECT *
FROM persons;

-- Delete the table persons from the database.
DROP TABLE persons;







