-- How much space do files in stages take?
-- Shows the size of all internal stages per day.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT usage_date, ROUND(average_stage_bytes / POWER(1024, 3), 1) AS stages_gb
FROM snowflake.account_usage.stage_storage_usage_history
WHERE usage_date >= DATEADD(day, -90, CURRENT_DATE())
ORDER BY usage_date DESC;
