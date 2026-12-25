-- Which tables are read almost in full?
-- Shows for each table which share of its blocks was really read.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT database_name, schema_name, table_name, SUM(num_queries) AS queries,
       SUM(partitions_scanned) AS blocks_read, SUM(partitions_pruned) AS blocks_skipped,
       ROUND(100 * SUM(partitions_scanned) / NULLIF(SUM(partitions_scanned) + SUM(partitions_pruned), 0), 1) AS percent_read
FROM snowflake.account_usage.table_query_pruning_history
WHERE interval_start_time >= DATEADD(day, -7, CURRENT_TIMESTAMP())
GROUP BY database_name, schema_name, table_name
ORDER BY blocks_read DESC;
