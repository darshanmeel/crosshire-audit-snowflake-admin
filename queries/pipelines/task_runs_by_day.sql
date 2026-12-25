-- How many task runs were good, failed or skipped each day?
-- Shows per day how many task runs succeeded, failed or were skipped.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT TO_DATE(scheduled_time) AS day, COUNT_IF(state = 'SUCCEEDED') AS succeeded,
       COUNT_IF(state LIKE 'FAILED%') AS failed, COUNT_IF(state = 'SKIPPED') AS skipped
FROM snowflake.account_usage.task_history
WHERE scheduled_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
GROUP BY TO_DATE(scheduled_time)
ORDER BY day DESC;
