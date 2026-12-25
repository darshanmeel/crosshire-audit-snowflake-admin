-- How long do files wait before Snowpipe loads them?
-- Shows how long files wait between arrival and load, per pipe and day.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT pipe_name, TO_DATE(pipe_received_time) AS day, COUNT(*) AS files,
       ROUND(AVG(DATEDIFF(second, pipe_received_time, last_load_time))) AS average_s,
       MAX(DATEDIFF(second, pipe_received_time, last_load_time)) AS longest_s
FROM snowflake.account_usage.copy_history
WHERE pipe_name IS NOT NULL
  AND pipe_received_time >= DATEADD(day, -14, CURRENT_TIMESTAMP())
GROUP BY pipe_name, TO_DATE(pipe_received_time)
ORDER BY day DESC, average_s DESC;
