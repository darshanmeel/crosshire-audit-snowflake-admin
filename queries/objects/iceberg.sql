-- Which Iceberg tables exist, and how big are they?
-- Lists the Iceberg tables with rows and size.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT table_catalog AS database_name, table_schema AS schema_name, table_name, table_owner AS owner,
       row_count, ROUND(bytes / POWER(1024, 3), 2) AS gb, created
FROM snowflake.account_usage.tables
WHERE deleted IS NULL
  AND is_iceberg = 'YES'
ORDER BY gb DESC NULLS LAST;
