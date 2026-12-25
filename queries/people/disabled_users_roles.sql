-- Which disabled users still hold roles?
-- Lists disabled users that still have roles.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT u.name, COUNT(*) AS roles, LISTAGG(g.role, ', ') AS role_names, u.last_success_login
FROM snowflake.account_usage.users u
JOIN snowflake.account_usage.grants_to_users g ON g.grantee_name = u.name AND g.deleted_on IS NULL
WHERE u.deleted_on IS NULL
  AND LOWER(TO_VARCHAR(u.disabled)) = 'true'
GROUP BY u.name, u.last_success_login
ORDER BY roles DESC;
