SELECT *
FROM engagement_data

--We want to clean and normalise the engagement data.
SELECT 
    EngagementID,
    ContentID,
    CampaignID,
    ProductID,
    (REPLACE
        (REPLACE
            (REPLACE
                (REPLACE(ContentType, 'Socialmedia', 'Social Media'), 'Newsletter', 'News letter'), 'Blog', 'Blog Post'), 'video', 'Video')) AS ContentType,
    LEFT(ViewsClicksCombined, CHARINDEX('-', ViewsClicksCombined) - 1) AS Views,
    RIGHT(ViewsClicksCombined, LEN(ViewsClicksCombined) - CHARINDEX('-', ViewsClicksCombined)) AS Clicks,
    Likes,
    CONVERT(DATE, EngagementDate) AS EngagmentDate
FROM engagement_data

