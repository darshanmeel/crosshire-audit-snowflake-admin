-- When did each warehouse start and stop?
-- Shows when each warehouse was started and stopped in the last 7 days.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT timestamp, warehouse_name, event_name, event_reason, size
FROM snowflake.account_usage.warehouse_events_history
WHERE timestamp >= DATEADD(day, -7, CURRENT_TIMESTAMP())
  AND event_name IN ('RESUME_WAREHOUSE', 'SUSPEND_WAREHOUSE')
  AND event_state = 'COMPLETED'
ORDER BY warehouse_name, timestamp DESC;
