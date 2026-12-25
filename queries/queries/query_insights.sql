-- What does Snowflake itself say about slow queries?
-- Counts the hints that Snowflake itself gives on slow queries.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT insight_type_id AS hint, insight_topic AS topic, is_opportunity, COUNT(*) AS times,
       COUNT(DISTINCT query_parameterized_hash) AS query_shapes, ANY_VALUE(query_id) AS example_query
FROM snowflake.account_usage.query_insights
WHERE start_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
GROUP BY insight_type_id, insight_topic, is_opportunity
ORDER BY times DESC;
