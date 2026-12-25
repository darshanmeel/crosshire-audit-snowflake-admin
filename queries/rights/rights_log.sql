-- Which rights on tables and views were given or taken away lately?
-- Lists all rights ever given on tables and views in the last 90 days, also those taken back.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT created_on, deleted_on, privilege, granted_on AS object_kind, table_catalog AS database_name,
       table_schema AS schema_name, name AS object_name, grantee_name AS role_name, granted_by
FROM snowflake.account_usage.grants_to_roles
WHERE granted_on IN ('TABLE', 'VIEW')
  AND (created_on >= DATEADD(day, -90, CURRENT_TIMESTAMP()) OR deleted_on >= DATEADD(day, -90, CURRENT_TIMESTAMP()))
ORDER BY GREATEST(created_on, COALESCE(deleted_on, created_on)) DESC;
