-- Which queries run out of memory?
-- Lists queries that did not fit into memory and wrote to disk.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT query_id, user_name, warehouse_name, warehouse_size, ROUND(total_elapsed_time / 1000) AS seconds,
       ROUND(bytes_spilled_to_local_storage / POWER(1024, 3), 1) AS local_gb,
       ROUND(bytes_spilled_to_remote_storage / POWER(1024, 3), 1) AS remote_gb
FROM snowflake.account_usage.query_history
WHERE start_time >= DATEADD(day, -7, CURRENT_TIMESTAMP())
  AND bytes_spilled_to_local_storage + bytes_spilled_to_remote_storage > 0
ORDER BY remote_gb DESC, local_gb DESC
LIMIT 100;
