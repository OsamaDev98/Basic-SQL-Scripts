/*
	Chapter_1: Query data
*/

--This is the database I use to retrieve data.
USE MyDatabase;

-- Retrieve all customer data.
SELECT *
FROM customers;

-- Retrieve all order data.
SELECT *
FROM orders;

-- Retrieve each customer`s name, country, and score.
SELECT
	first_name,
	country,
	score
FROM customers;

-- Retrieve customers with a score not equal to 0.
SELECT *
FROM customers
WHERE score != 0;

-- Retrieve customers from Germany.
SELECT 
	first_name,
	country
FROM customers
WHERE country = 'Germany';

/*
	Retrieve all customers and
	sort the result by the highest score.
*/
SELECT *
FROM customers
ORDER BY score DESC;

/*
	Retrieve all customers and
	sort the result by the lowest score.
*/
SELECT *
FROM customers
ORDER BY score ASC;

/*
	Retrieve all customers and
	sort the result by country and then by the highest score.
*/
SELECT *
FROM
	customers
ORDER BY
	country ASC,
	score DESC;

-- Find the total score for each country.
SELECT 
	country,
	SUM(score) AS Total_score
FROM 
	customers
GROUP BY
	country
ORDER BY
	Total_score DESC;

-- Find the total score and total number of customers for each country.
SELECT
	country,
	SUM(score) AS Total_score,
	COUNT(id)	AS Total_customers
FROM
	customers
GROUP BY
	country;

/*
	Find the average score for each country
	considering only customers with a score not equal to 0
	and return only those countries with an average score greater than 430
*/
SELECT 
	country,
	AVG(score) AS AVG_score
FROM
	customers
WHERE
	score != 0
GROUP BY
	country
HAVING
	AVG(score) > 430;

-- Return unique lost of countries
SELECT DISTINCT
	country
FROM
	customers;

-- Retrieve only 3 customers.
SELECT
	TOP 3 *
FROM
	customers;

-- Retrieve the top 3 customers with the highest scores.
SELECT
	TOP 3 *
FROM
	customers
ORDER BY
	score DESC;

-- Retrive the lowest 2 customers based on score.
SELECT
	TOP 2 *
FROM
	customers
ORDER BY
	score ASC;

-- Get the two most recent orders
SELECT
	TOP 2 *
FROM
	orders
ORDER BY
	order_date DESC;










