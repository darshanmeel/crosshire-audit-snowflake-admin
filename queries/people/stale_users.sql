-- Which users have not signed in for 90 days?
-- Lists active users who have not signed in for 90 days, or never.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT name, type, created_on, last_success_login,
       DATEDIFF(day, last_success_login, CURRENT_TIMESTAMP()) AS days_since
FROM snowflake.account_usage.users
WHERE deleted_on IS NULL
  AND LOWER(TO_VARCHAR(disabled)) = 'false'
  AND (last_success_login IS NULL OR last_success_login < DATEADD(day, -90, CURRENT_TIMESTAMP()))
ORDER BY last_success_login NULLS FIRST;
