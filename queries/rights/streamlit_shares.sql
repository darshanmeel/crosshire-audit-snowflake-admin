-- With whom is each Streamlit app shared?
-- Lists the Streamlit apps and the roles that may open them.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT table_catalog AS database_name, table_schema AS schema_name, name AS app, privilege,
       grantee_name AS role_name, created_on AS since
FROM snowflake.account_usage.grants_to_roles
WHERE deleted_on IS NULL
  AND granted_on = 'STREAMLIT'
ORDER BY app, role_name;
