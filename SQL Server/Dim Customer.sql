--viewing the customer and geography tables
SELECT *
FROM customers

SELECT *
FROM geography

--write a statement to join the dim geography table to the dim customer table
SELECT
	c.CustomerID,
	c.CustomerName,
	c.Email,
	c.Gender,
	c.Age,
	g.Country,
	g.City,
	CASE
		WHEN c.age < 30 THEN 'Young Adult'
		WHEN c.age BETWEEN 30 AND 50 THEN 'Adult'
		ELSE 'Old'
	END AS AgeCategory
FROM customers as c
INNER JOIN
	geography as g
ON 
	c.GeographyID = g.GeographyID;

