-- Which tables are rewritten most?
-- Shows which tables had the most rows changed or deleted in the last 30 days.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT database_name, schema_name, table_name, SUM(rows_added) AS rows_added,
       SUM(rows_updated) AS rows_updated, SUM(rows_removed) AS rows_removed,
       COUNT(DISTINCT TO_DATE(start_time)) AS days_with_changes
FROM snowflake.account_usage.table_dml_history
WHERE start_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
GROUP BY database_name, schema_name, table_name
ORDER BY SUM(rows_updated) + SUM(rows_removed) DESC;
