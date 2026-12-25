-- How did the dbt project runs inside Snowflake end?
-- Lists the runs of dbt projects inside Snowflake in the last 14 days.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT query_start_time AS started, object_name AS project, command, args, state, user_name,
       DATEDIFF(second, query_start_time, query_end_time) AS seconds, error_message
FROM snowflake.account_usage.dbt_project_execution_history
WHERE query_start_time >= DATEADD(day, -14, CURRENT_TIMESTAMP())
ORDER BY started DESC;
