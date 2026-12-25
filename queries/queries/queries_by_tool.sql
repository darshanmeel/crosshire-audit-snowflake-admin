-- Which tools send queries?
-- Shows which tools send queries, with number of queries and people.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT s.client_application_id AS tool, COUNT(*) AS queries, COUNT(DISTINCT q.user_name) AS people,
       MAX(q.start_time) AS last_used
FROM snowflake.account_usage.query_history q
JOIN snowflake.account_usage.sessions s ON s.session_id = q.session_id
WHERE q.start_time >= DATEADD(day, -7, CURRENT_TIMESTAMP())
GROUP BY s.client_application_id
ORDER BY queries DESC;
