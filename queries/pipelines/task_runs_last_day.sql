-- How did the task runs of the last 24 hours end?
-- Lists the task runs of the last 24 hours, without delay.
-- Needs: Any role; shows only what the role can see

SELECT name AS task, database_name, schema_name, state, scheduled_time, completed_time, error_message
FROM TABLE(snowflake.information_schema.task_history(
       SCHEDULED_TIME_RANGE_START => DATEADD(hour, -24, CURRENT_TIMESTAMP()), RESULT_LIMIT => 1000))
ORDER BY scheduled_time DESC;
