-- How busy is this warehouse right now?
-- Shows how busy one warehouse is right now. Put its name into the query.
-- Needs: MONITOR USAGE, or MONITOR on the warehouse

SELECT start_time, end_time, avg_running, avg_queued_load, avg_queued_provisioning, avg_blocked
FROM TABLE(snowflake.information_schema.warehouse_load_history(
       DATE_RANGE_START => DATEADD(hour, -6, CURRENT_TIMESTAMP()), WAREHOUSE_NAME => 'MY_WAREHOUSE'))
ORDER BY start_time DESC;
