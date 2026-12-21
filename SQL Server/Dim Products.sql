--viewing the products table
SELECT *
FROM products

--Let's categorise products based on price
SELECT
	ProductID,
	ProductName,
	Price,
	Category,
	CASE
		WHEN Price < 100 THEN 'Low'
		WHEN Price BETWEEN 100 AND 200 THEN 'Medium'
		ELSE 'High'
	END AS PriceCategory
from
	products