SELECT *
FROM customer_reviews

-- there are whitespace issues in the ReviewText, let's fix them.
SELECT
	ReviewID,
	CustomerID,
	ProductID,
	ReviewDate,
	Rating,
	REPLACE(ReviewText, '  ', ' ') AS ReviewText
FROM customer_reviews;