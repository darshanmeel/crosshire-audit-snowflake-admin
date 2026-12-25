-- Who holds an admin role?
-- Lists who holds one of the five strong system roles directly.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT g.role, g.grantee_name AS user_name, u.type, u.has_mfa, g.granted_by, g.created_on AS since
FROM snowflake.account_usage.grants_to_users g
LEFT JOIN snowflake.account_usage.users u ON u.name = g.grantee_name AND u.deleted_on IS NULL
WHERE g.deleted_on IS NULL
  AND g.role IN ('ACCOUNTADMIN', 'SECURITYADMIN', 'SYSADMIN', 'USERADMIN', 'ORGADMIN')
ORDER BY g.role, user_name;
