-- Who reads each column, and when last?
-- Shows who read which column of one table in the last 30 days. Put your table name into the filter.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE; Enterprise Edition

SELECT c.value:columnName::VARCHAR AS column_name, a.user_name, COUNT(DISTINCT a.query_id) AS queries,
       MAX(a.query_start_time) AS last_read
FROM snowflake.account_usage.access_history a,
     LATERAL FLATTEN(input => a.base_objects_accessed) o,
     LATERAL FLATTEN(input => o.value:columns) c
WHERE a.query_start_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
  AND o.value:objectName::VARCHAR = 'MY_DB.MY_SCHEMA.MY_TABLE'
GROUP BY column_name, a.user_name
ORDER BY queries DESC;
