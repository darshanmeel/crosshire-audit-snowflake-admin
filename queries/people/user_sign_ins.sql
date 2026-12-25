-- How often did each user sign in, and how?
-- Lists each person with the number of sign-ins, the last one and the ways used to sign in.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT user_name,
       COUNT(*) AS sign_ins,
       COUNT_IF(second_authentication_factor IS NOT NULL) AS used_mfa,
       LISTAGG(DISTINCT first_authentication_factor, ', ') AS ways,
       MAX(event_timestamp) AS last_sign_in
FROM snowflake.account_usage.login_history
WHERE is_success = 'YES'
  AND event_timestamp >= DATEADD(day, -30, CURRENT_TIMESTAMP())
GROUP BY user_name
ORDER BY sign_ins DESC;
