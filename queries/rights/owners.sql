-- Which role owns how many objects?
-- Counts how many tables, views and other objects each role owns.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT grantee_name AS owner_role, granted_on AS object_kind, COUNT(*) AS objects
FROM snowflake.account_usage.grants_to_roles
WHERE deleted_on IS NULL
  AND privilege = 'OWNERSHIP'
GROUP BY grantee_name, granted_on
ORDER BY objects DESC;
