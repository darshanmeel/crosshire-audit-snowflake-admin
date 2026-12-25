-- How fresh are the Snowflake usage views?
-- Shows the newest row of the main system views, and how old it is.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT 'query_history' AS view_name, MAX(start_time) AS newest, DATEDIFF(minute, MAX(start_time), CURRENT_TIMESTAMP()) AS minutes_behind
FROM snowflake.account_usage.query_history
UNION ALL
SELECT 'login_history', MAX(event_timestamp), DATEDIFF(minute, MAX(event_timestamp), CURRENT_TIMESTAMP())
FROM snowflake.account_usage.login_history
UNION ALL
SELECT 'warehouse_metering_history', MAX(end_time), DATEDIFF(minute, MAX(end_time), CURRENT_TIMESTAMP())
FROM snowflake.account_usage.warehouse_metering_history
UNION ALL
SELECT 'metering_history', MAX(end_time), DATEDIFF(minute, MAX(end_time), CURRENT_TIMESTAMP())
FROM snowflake.account_usage.metering_history
UNION ALL
SELECT 'task_history', MAX(completed_time), DATEDIFF(minute, MAX(completed_time), CURRENT_TIMESTAMP())
FROM snowflake.account_usage.task_history
ORDER BY minutes_behind DESC;
