-- How many credits did each user's queries use?
-- Shows the credits of the queries of each user in the last 30 days.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT user_name, COUNT(*) AS queries, ROUND(SUM(credits_attributed_compute), 2) AS credits
FROM snowflake.account_usage.query_attribution_history
WHERE start_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
GROUP BY user_name
ORDER BY credits DESC;
