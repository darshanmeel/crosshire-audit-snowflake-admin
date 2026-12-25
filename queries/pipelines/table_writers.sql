-- Who writes to each table, and when last?
-- Shows which users or jobs write to which table, by kind of statement.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE; Enterprise Edition

SELECT o.value:objectName::VARCHAR AS table_name, a.user_name, q.query_type, COUNT(*) AS times, MAX(a.query_start_time) AS last_write
FROM snowflake.account_usage.access_history a
JOIN snowflake.account_usage.query_history q ON q.query_id = a.query_id,
     LATERAL FLATTEN(input => a.objects_modified) o
WHERE a.query_start_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
GROUP BY table_name, a.user_name, q.query_type
ORDER BY times DESC;
