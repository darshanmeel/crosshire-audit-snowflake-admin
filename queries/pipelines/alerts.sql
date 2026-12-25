-- Which alerts fired or failed?
-- Shows for each alert how often it was checked, how often it fired and how often it failed.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT database_name, schema_name, name AS alert, COUNT(*) AS checks,
       COUNT_IF(state = 'TRIGGERED') AS fired, COUNT_IF(state LIKE '%FAILED') AS failed,
       MAX(completed_time) AS last_check, MAX(error_message) AS example_error
FROM snowflake.account_usage.alert_history
WHERE scheduled_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
GROUP BY database_name, schema_name, name
ORDER BY failed DESC, fired DESC;
