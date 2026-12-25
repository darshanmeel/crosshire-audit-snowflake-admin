-- At which hours is the account busy?
-- Shows how many queries run in each hour of the day, per warehouse.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT warehouse_name, HOUR(start_time) AS hour_of_day, COUNT(*) AS queries,
       ROUND(AVG(total_elapsed_time) / 1000, 1) AS average_s
FROM snowflake.account_usage.query_history
WHERE start_time >= DATEADD(day, -14, CURRENT_TIMESTAMP())
  AND warehouse_name IS NOT NULL
GROUP BY warehouse_name, HOUR(start_time)
ORDER BY warehouse_name, hour_of_day;
