-- Which tables have not changed for the longest time?
-- Lists the tables that have not changed for the longest time, with their size.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT table_catalog AS database_name, table_schema AS schema_name, table_name, table_owner AS owner, row_count,
       ROUND(bytes / POWER(1024, 3), 2) AS gb, last_altered,
       DATEDIFF(day, last_altered, CURRENT_TIMESTAMP()) AS days_unchanged
FROM snowflake.account_usage.tables
WHERE deleted IS NULL
  AND table_type = 'BASE TABLE'
ORDER BY last_altered
LIMIT 100;
