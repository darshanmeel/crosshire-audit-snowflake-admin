-- Which tables keep more history than live data?
-- Lists tables that keep more history than live data.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT table_catalog AS database_name, table_schema AS schema_name, table_name,
       ROUND(active_bytes / POWER(1024, 3), 1) AS live_gb,
       ROUND((time_travel_bytes + failsafe_bytes) / POWER(1024, 3), 1) AS history_gb
FROM snowflake.account_usage.table_storage_metrics
WHERE NOT deleted
  AND time_travel_bytes + failsafe_bytes > active_bytes
ORDER BY time_travel_bytes + failsafe_bytes DESC;
