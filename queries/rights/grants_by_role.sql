-- How many rights does each role have, by kind?
-- Counts the rights of each role by kind of object.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT grantee_name AS role_name, granted_on AS object_kind, privilege, COUNT(*) AS objects
FROM snowflake.account_usage.grants_to_roles
WHERE deleted_on IS NULL
GROUP BY grantee_name, granted_on, privilege
ORDER BY objects DESC;
