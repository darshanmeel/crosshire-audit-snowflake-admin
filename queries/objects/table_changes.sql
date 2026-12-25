-- Who created, changed or dropped a table, and when?
-- Lists tables that were created, changed or dropped in the last 30 days.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT table_catalog AS database_name, table_schema AS schema_name, table_name, created, last_ddl, last_ddl_by, deleted
FROM snowflake.account_usage.tables
WHERE GREATEST(created, COALESCE(last_ddl, created), COALESCE(deleted, created)) >= DATEADD(day, -30, CURRENT_TIMESTAMP())
ORDER BY GREATEST(created, COALESCE(last_ddl, created), COALESCE(deleted, created)) DESC;
