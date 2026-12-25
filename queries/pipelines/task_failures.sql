-- Which tasks fail?
-- Lists the tasks that failed in the last 7 days, with the newest error.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT database_name, schema_name, name AS task, COUNT_IF(state LIKE 'FAILED%') AS failures,
       MAX(IFF(state LIKE 'FAILED%', completed_time, NULL)) AS last_failure,
       MAX(IFF(state = 'SUCCEEDED', completed_time, NULL)) AS last_success,
       MAX_BY(error_message, IFF(state LIKE 'FAILED%', completed_time, NULL)) AS last_error
FROM snowflake.account_usage.task_history
WHERE scheduled_time >= DATEADD(day, -7, CURRENT_TIMESTAMP())
GROUP BY database_name, schema_name, name
HAVING failures > 0
ORDER BY failures DESC;
