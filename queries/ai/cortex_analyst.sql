-- Who uses Cortex Analyst, and how much?
-- Shows who asks questions in Cortex Analyst, how many per day and the credits.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT TO_DATE(start_time) AS day, username AS user_name, SUM(request_count) AS questions, ROUND(SUM(credits), 3) AS credits
FROM snowflake.account_usage.cortex_analyst_usage_history
WHERE start_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
GROUP BY TO_DATE(start_time), username
ORDER BY day DESC, credits DESC;
