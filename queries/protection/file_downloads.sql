-- Who took files out: downloads from stages and unloads?
-- Shows who wrote data to files or fetched files in the last 30 days.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT user_name, TO_DATE(start_time) AS day, query_type, COUNT(*) AS times, SUM(rows_unloaded) AS rows_written
FROM snowflake.account_usage.query_history
WHERE start_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
  AND query_type IN ('UNLOAD', 'GET_FILES')
  AND execution_status = 'SUCCESS'
GROUP BY user_name, TO_DATE(start_time), query_type
ORDER BY day DESC, rows_written DESC NULLS LAST;
