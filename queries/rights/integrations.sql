-- Which integrations exist, and which roles may use them?
-- Lists the integrations, the doors between this account and other systems, and the roles that may use them.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT g.name AS integration, g.privilege, g.grantee_name AS role_name, g.granted_by, g.created_on AS since
FROM snowflake.account_usage.grants_to_roles g
WHERE g.deleted_on IS NULL
  AND g.granted_on = 'INTEGRATION'
ORDER BY integration, privilege, role_name;
