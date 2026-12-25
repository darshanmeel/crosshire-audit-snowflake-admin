-- Which loads bring many tiny files?
-- Shows number and average size of the loaded files per table.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT table_catalog_name AS database_name, table_schema_name AS schema_name, table_name, COUNT(*) AS files,
       ROUND(AVG(file_size) / POWER(1024, 2), 2) AS average_mb, ROUND(SUM(file_size) / POWER(1024, 3), 2) AS total_gb
FROM snowflake.account_usage.copy_history
WHERE last_load_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
GROUP BY table_catalog_name, table_schema_name, table_name
ORDER BY files DESC;
