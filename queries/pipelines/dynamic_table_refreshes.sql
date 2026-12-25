-- How often did each dynamic table refresh, and did it work?
-- Shows per dynamic table and day how often it was refreshed, and how many refreshes failed.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT database_name, schema_name, name AS dynamic_table, TO_DATE(refresh_start_time) AS day,
       COUNT(*) AS refreshes, COUNT_IF(refresh_action = 'NO_DATA') AS without_new_data, COUNT_IF(state = 'FAILED') AS failed,
       ROUND(AVG(DATEDIFF(second, refresh_start_time, refresh_end_time)), 1) AS average_s
FROM snowflake.account_usage.dynamic_table_refresh_history
WHERE refresh_start_time >= DATEADD(day, -14, CURRENT_TIMESTAMP())
GROUP BY database_name, schema_name, name, TO_DATE(refresh_start_time)
ORDER BY day DESC, failed DESC, refreshes DESC;
