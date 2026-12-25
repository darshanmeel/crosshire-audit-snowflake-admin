-- Which tasks are paused or no longer run?
-- Lists all tasks with state, schedule and last run.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT t.task_database AS database_name, t.task_schema AS schema_name, t.task_name, t.state, t.schedule,
       t.last_suspended_reason, MAX(h.completed_time) AS last_run
FROM snowflake.account_usage.tasks t
LEFT JOIN snowflake.account_usage.task_history h
       ON h.name = t.task_name AND h.schema_name = t.task_schema AND h.database_name = t.task_database
WHERE t.deleted IS NULL
GROUP BY t.task_database, t.task_schema, t.task_name, t.state, t.schedule, t.last_suspended_reason
ORDER BY t.state DESC, last_run;
