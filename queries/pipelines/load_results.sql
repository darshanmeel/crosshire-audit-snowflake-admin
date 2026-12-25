-- Which loads failed or lost rows?
-- Shows per table how many files were loaded and how many failed.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT table_catalog_name AS database_name, table_schema_name AS schema_name, table_name, COUNT(*) AS files,
       COUNT_IF(status = 'Loaded') AS loaded, COUNT_IF(status <> 'Loaded') AS not_loaded,
       SUM(row_count) AS rows_loaded, MAX(first_error_message) AS last_error
FROM snowflake.account_usage.copy_history
WHERE last_load_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
GROUP BY table_catalog_name, table_schema_name, table_name
ORDER BY not_loaded DESC, files DESC;
