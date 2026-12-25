-- Which AI functions are used, by whom?
-- Shows who uses AI functions such as AI_COMPLETE, with which model and how many credits.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT u.name AS user_name, f.function_name, f.model_name, COUNT(DISTINCT f.query_id) AS queries,
       ROUND(SUM(f.credits), 3) AS credits
FROM snowflake.account_usage.cortex_ai_functions_usage_history f
LEFT JOIN snowflake.account_usage.users u ON u.user_id = f.user_id
WHERE f.start_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
GROUP BY u.name, f.function_name, f.model_name
ORDER BY credits DESC;
