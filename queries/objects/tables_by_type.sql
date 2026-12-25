-- How many tables of each type are in each database?
-- Counts the tables per database and kind, with rows and size.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT table_catalog AS database_name, table_type, is_transient, COUNT(*) AS tables,
       SUM(row_count) AS table_rows, ROUND(SUM(bytes) / POWER(1024, 3), 1) AS gb
FROM snowflake.account_usage.tables
WHERE deleted IS NULL
  AND table_schema <> 'INFORMATION_SCHEMA'
GROUP BY table_catalog, table_type, is_transient
ORDER BY gb DESC NULLS LAST;
