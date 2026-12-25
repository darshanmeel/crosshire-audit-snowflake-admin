-- Which views exist?
-- Lists the views with owner and whether they are secure.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT table_catalog AS database_name, table_schema AS schema_name, table_name AS view_name, table_owner AS owner,
       is_secure, created, last_ddl, last_ddl_by
FROM snowflake.account_usage.views
WHERE deleted IS NULL
  AND table_schema <> 'INFORMATION_SCHEMA'
ORDER BY database_name, schema_name, view_name;
