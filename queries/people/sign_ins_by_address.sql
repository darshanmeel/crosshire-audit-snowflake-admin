-- From which addresses and tools do people sign in, and how often does it fail?
-- Counts the sign-ins of the last 30 days per person, address and tool, and how many failed.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT user_name, client_ip, reported_client_type AS tool,
       COUNT(*) AS sign_ins,
       COUNT_IF(is_success = 'NO') AS failed,
       MAX(event_timestamp) AS last_try
FROM snowflake.account_usage.login_history
WHERE event_timestamp >= DATEADD(day, -30, CURRENT_TIMESTAMP())
GROUP BY user_name, client_ip, reported_client_type
ORDER BY failed DESC, sign_ins DESC;
