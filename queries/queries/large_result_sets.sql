-- Which queries send very large results to a tool?
-- Lists the queries that returned the most rows to a person or a tool in the last 7 days.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT query_id, user_name, start_time, rows_produced,
       ROUND(bytes_written_to_result / POWER(1024, 2), 1) AS result_mb, LEFT(query_text, 100) AS query_start
FROM snowflake.account_usage.query_history
WHERE start_time >= DATEADD(day, -7, CURRENT_TIMESTAMP())
  AND query_type = 'SELECT'
  AND rows_produced > 100000
ORDER BY rows_produced DESC
LIMIT 100;
