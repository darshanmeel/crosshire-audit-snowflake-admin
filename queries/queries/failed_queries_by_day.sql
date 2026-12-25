-- How many queries failed each day?
-- Shows per day how many queries ran and how many failed.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT TO_DATE(start_time) AS day, COUNT(*) AS queries, COUNT_IF(execution_status = 'FAIL') AS failed,
       ROUND(100 * COUNT_IF(execution_status = 'FAIL') / COUNT(*), 1) AS failed_percent
FROM snowflake.account_usage.query_history
WHERE start_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
GROUP BY TO_DATE(start_time)
ORDER BY day DESC;
