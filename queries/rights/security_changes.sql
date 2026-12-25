-- Who changed users, roles or security settings?
-- Lists statements that changed users, roles, policies or integrations in the last 30 days.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT start_time, user_name, role_name, query_type, LEFT(query_text, 200) AS statement
FROM snowflake.account_usage.query_history
WHERE start_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
  AND execution_status = 'SUCCESS'
  AND (query_type IN ('CREATE_USER', 'ALTER_USER', 'DROP_USER', 'CREATE_ROLE', 'DROP_ROLE', 'GRANT', 'REVOKE')
       OR REGEXP_LIKE(query_text, '\\s*(create|alter|drop)\\s.*(policy|integration|account)\\s.*', 'is'))
ORDER BY start_time DESC;
