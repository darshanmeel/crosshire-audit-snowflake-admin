-- Which errors come up most?
-- Lists the errors of the last 7 days, most frequent first.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT error_code, LEFT(error_message, 150) AS error, COUNT(*) AS times, COUNT(DISTINCT user_name) AS users,
       MAX(start_time) AS last_time
FROM snowflake.account_usage.query_history
WHERE start_time >= DATEADD(day, -7, CURRENT_TIMESTAMP())
  AND execution_status = 'FAIL'
GROUP BY error_code, LEFT(error_message, 150)
ORDER BY times DESC;
