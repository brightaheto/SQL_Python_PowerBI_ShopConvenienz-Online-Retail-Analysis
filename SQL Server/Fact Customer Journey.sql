SELECT *
FROM customer_journey

--there seems to be duplicates in the data table and we want to verify that using a Common Table Expression (CTE)

WITH DuplicateRecords AS (
    SELECT
        JourneyID,
        CustomerID,
        ProductID,
        VisitDate,
        Stage,
        Action,
        Duration,

        ROW_NUMBER() OVER (
            PARTITION BY
                CustomerID,
                ProductID,
                VisitDate,
                Stage,
                Action
            ORDER BY JourneyID
        ) AS RowNumber

    FROM customer_journey
)
SELECT *
FROM DuplicateRecords
WHERE RowNumber > 1
ORDER BY JourneyID;

-- We have verified that there are 79 duplicate records.
-- Replace NULL durations with the average duration
WITH CleanedJourney AS (
    SELECT
        JourneyID,
        CustomerID,
        ProductID,
        VisitDate,
        Stage,
        Action,
        Duration,

        AVG(Duration) OVER (
            PARTITION BY VisitDate
        ) AS avg_duration,

        ROW_NUMBER() OVER ( --	Calculates the average duration for each date, ignoring NULL values.
            PARTITION BY
                CustomerID,
                ProductID,
                VisitDate,
                Stage,
                Action
            ORDER BY JourneyID
        ) AS row_num

    FROM customer_journey
)

SELECT
    JourneyID,
    CustomerID,
    ProductID,
    VisitDate,
    Stage,
    Action,
    COALESCE(Duration, avg_duration) AS Duration --Keeps the original duration if available; otherwise, substitutes the average duration.

FROM CleanedJourney
WHERE row_num = 1;