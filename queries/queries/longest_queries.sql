-- Which queries run longest?
-- Lists the 100 longest queries of the last 7 days.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT query_id, user_name, warehouse_name, start_time, ROUND(total_elapsed_time / 1000) AS seconds,
       ROUND(queued_overload_time / 1000) AS waited_s, LEFT(query_text, 100) AS query_start
FROM snowflake.account_usage.query_history
WHERE start_time >= DATEADD(day, -7, CURRENT_TIMESTAMP())
ORDER BY total_elapsed_time DESC
LIMIT 100;
