-- Which users can read this table, through all roles?
-- Follows the roles upwards and lists every person who can read one table. Put your names into the first lines.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

WITH RECURSIVE readers AS (
  SELECT grantee_name AS role_name, 1 AS steps
  FROM snowflake.account_usage.grants_to_roles
  WHERE deleted_on IS NULL
    AND granted_on = 'TABLE'
    AND table_catalog = 'MY_DB' AND table_schema = 'MY_SCHEMA' AND name = 'MY_TABLE'
    AND privilege IN ('SELECT', 'OWNERSHIP')
  UNION ALL
  SELECT g.grantee_name, r.steps + 1
  FROM snowflake.account_usage.grants_to_roles g
  JOIN readers r ON g.name = r.role_name
  WHERE g.deleted_on IS NULL
    AND g.granted_on = 'ROLE' AND g.privilege = 'USAGE' AND g.granted_to = 'ROLE'
    AND r.steps < 15
)
SELECT DISTINCT u.grantee_name AS user_name, r.role_name AS via, r.steps
FROM readers r
JOIN snowflake.account_usage.grants_to_users u ON u.role = r.role_name AND u.deleted_on IS NULL
ORDER BY user_name, r.steps;
