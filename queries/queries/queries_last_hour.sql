-- What ran in the last hour, and did it work?
-- Lists the newest queries of the last hour, without the delay of the other views.
-- Needs: Any role; more with MONITOR

SELECT start_time, user_name, warehouse_name, execution_status, ROUND(total_elapsed_time / 1000, 1) AS seconds,
       error_message, LEFT(query_text, 100) AS query_start
FROM TABLE(snowflake.information_schema.query_history(
       END_TIME_RANGE_START => DATEADD(hour, -1, CURRENT_TIMESTAMP()), RESULT_LIMIT => 1000))
ORDER BY start_time DESC;
