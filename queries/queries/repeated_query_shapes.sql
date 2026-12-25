-- Which queries run again and again?
-- Groups queries that differ only in their values, and shows which run most often.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT query_parameterized_hash AS shape, COUNT(*) AS runs, COUNT(DISTINCT user_name) AS users,
       ROUND(SUM(total_elapsed_time) / 1000) AS total_s, ROUND(AVG(total_elapsed_time) / 1000, 1) AS average_s,
       ANY_VALUE(LEFT(query_text, 100)) AS example
FROM snowflake.account_usage.query_history
WHERE start_time >= DATEADD(day, -7, CURRENT_TIMESTAMP())
  AND query_parameterized_hash IS NOT NULL
GROUP BY query_parameterized_hash
HAVING COUNT(*) >= 10
ORDER BY total_s DESC
LIMIT 100;
