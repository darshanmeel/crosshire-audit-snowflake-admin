-- Who used each Streamlit app, and when?
-- Shows who used Streamlit apps in the last 30 days, and how many queries they ran.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT TRY_PARSE_JSON(query_tag):StreamlitName::VARCHAR AS app, user_name,
       COUNT(*) AS queries, COUNT(DISTINCT TO_DATE(start_time)) AS days, MAX(start_time) AS last_used
FROM snowflake.account_usage.query_history
WHERE start_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
  AND query_tag LIKE '%StreamlitName%'
GROUP BY app, user_name
ORDER BY last_used DESC;
