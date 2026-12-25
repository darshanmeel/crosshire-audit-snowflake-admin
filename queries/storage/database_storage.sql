-- How big is each database, on average per day?
-- Shows the average size of each database in the last 30 days.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT database_name, ROUND(AVG(average_database_bytes) / POWER(1024, 3), 1) AS data_gb,
       ROUND(AVG(average_failsafe_bytes) / POWER(1024, 3), 1) AS fail_safe_gb
FROM snowflake.account_usage.database_storage_usage_history
WHERE usage_date >= DATEADD(day, -30, CURRENT_DATE())
GROUP BY database_name
ORDER BY data_gb DESC;
