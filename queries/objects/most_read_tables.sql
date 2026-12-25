-- Which tables are read most, and by how many users?
-- Shows how often each table was read in the last 30 days, by how many people, and when last.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE; Enterprise Edition

SELECT o.value:objectName::VARCHAR AS table_name, COUNT(DISTINCT a.query_id) AS queries,
       COUNT(DISTINCT a.user_name) AS people, MAX(a.query_start_time) AS last_read
FROM snowflake.account_usage.access_history a,
     LATERAL FLATTEN(input => a.base_objects_accessed) o
WHERE a.query_start_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
  AND o.value:objectDomain::VARCHAR = 'Table'
GROUP BY table_name
ORDER BY queries DESC;
