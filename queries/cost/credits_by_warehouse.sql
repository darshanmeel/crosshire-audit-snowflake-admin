-- How many credits did each warehouse use per day?
-- Shows the credits of each warehouse per day.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT TO_DATE(start_time) AS day, warehouse_name, ROUND(SUM(credits_used), 2) AS credits
FROM snowflake.account_usage.warehouse_metering_history
WHERE start_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
GROUP BY TO_DATE(start_time), warehouse_name
ORDER BY day DESC, credits DESC;
