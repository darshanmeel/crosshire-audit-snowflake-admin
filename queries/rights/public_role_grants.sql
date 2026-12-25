-- What can every user do through the role PUBLIC?
-- Lists what the role PUBLIC may do. Every user has this role.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT privilege, granted_on AS object_kind, table_catalog AS database_name, table_schema AS schema_name,
       name AS object_name, granted_by, created_on AS since
FROM snowflake.account_usage.grants_to_roles
WHERE deleted_on IS NULL
  AND grantee_name = 'PUBLIC'
ORDER BY object_kind, database_name, schema_name, object_name;
