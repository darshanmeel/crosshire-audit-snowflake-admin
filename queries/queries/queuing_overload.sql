-- When do queries wait for a free slot?
-- Shows per warehouse and day how many queries had to wait because it was full.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT warehouse_name, TO_DATE(start_time) AS day, COUNT(*) AS queries,
       COUNT_IF(queued_overload_time > 0) AS waited,
       ROUND(MAX(queued_overload_time) / 1000) AS longest_wait_s
FROM snowflake.account_usage.query_history
WHERE start_time >= DATEADD(day, -14, CURRENT_TIMESTAMP())
  AND warehouse_name IS NOT NULL
GROUP BY warehouse_name, TO_DATE(start_time)
HAVING waited > 0
ORDER BY waited DESC;
