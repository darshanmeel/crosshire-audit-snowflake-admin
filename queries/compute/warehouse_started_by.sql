-- Who starts each warehouse?
-- Shows whose queries start which warehouse, and how often.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT warehouse_name, user_name, COUNT(*) AS starts, MAX(timestamp) AS last_start
FROM snowflake.account_usage.warehouse_events_history
WHERE timestamp >= DATEADD(day, -30, CURRENT_TIMESTAMP())
  AND event_name = 'RESUME_WAREHOUSE'
GROUP BY warehouse_name, user_name
ORDER BY starts DESC;
