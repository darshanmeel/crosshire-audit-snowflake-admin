-- How old are the keys and access tokens?
-- Lists keys and access tokens with their age, last use and end date.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT user_name, type, name, status, created_on,
       DATEDIFF(day, created_on, CURRENT_TIMESTAMP()) AS age_days,
       last_used_on, expiration_date
FROM snowflake.account_usage.credentials
ORDER BY age_days DESC;
