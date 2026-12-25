-- Which Cortex agents are used, and by whom?
-- Shows which Cortex agents are used, by whom, and the credits.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT agent_name, user_name, COUNT(DISTINCT request_id) AS requests, SUM(tokens) AS tokens,
       ROUND(SUM(token_credits), 3) AS credits
FROM snowflake.account_usage.cortex_agent_usage_history
WHERE start_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
GROUP BY agent_name, user_name
ORDER BY credits DESC;
