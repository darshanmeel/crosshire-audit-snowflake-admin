-- How many rows come and go per table and month?
-- Shows how many rows each table gained and lost per month.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT DATE_TRUNC(month, start_time) AS month, database_name, schema_name, table_name,
       SUM(rows_added) AS rows_added, SUM(rows_removed) AS rows_removed,
       SUM(rows_added) - SUM(rows_removed) AS net_rows
FROM snowflake.account_usage.table_dml_history
WHERE start_time >= DATEADD(month, -6, CURRENT_TIMESTAMP())
GROUP BY month, database_name, schema_name, table_name
ORDER BY month DESC, net_rows DESC;
