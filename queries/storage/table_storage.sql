-- How big is each table, with its history?
-- Lists the biggest tables, split into live data, history and fail-safe copy.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT table_catalog AS database_name, table_schema AS schema_name, table_name,
       ROUND(active_bytes / POWER(1024, 3), 1) AS live_gb,
       ROUND(time_travel_bytes / POWER(1024, 3), 1) AS history_gb,
       ROUND(failsafe_bytes / POWER(1024, 3), 1) AS fail_safe_gb
FROM snowflake.account_usage.table_storage_metrics
WHERE NOT deleted
ORDER BY active_bytes + time_travel_bytes + failsafe_bytes DESC
LIMIT 100;
