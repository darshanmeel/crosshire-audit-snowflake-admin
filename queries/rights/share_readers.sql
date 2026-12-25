-- Which outside account reads which share?
-- Shows which other accounts have read which of your listings in the last 30 days.
-- Needs: Read access to the SNOWFLAKE database

SELECT listing_global_name, share_name, consumer_account_name, consumer_account_organization,
       COUNT(*) AS queries, MIN(query_date) AS first_day, MAX(query_date) AS last_day
FROM snowflake.data_sharing_usage.listing_access_history
WHERE query_date >= DATEADD(day, -30, CURRENT_DATE())
GROUP BY listing_global_name, share_name, consumer_account_name, consumer_account_organization
ORDER BY queries DESC;
