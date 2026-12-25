-- How does storage grow day by day?
-- Shows the stored data of the whole account per day, in terabytes.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT usage_date, ROUND(storage_bytes / POWER(1024, 4), 3) AS tables_tb,
       ROUND(stage_bytes / POWER(1024, 4), 3) AS stages_tb,
       ROUND(failsafe_bytes / POWER(1024, 4), 3) AS fail_safe_tb
FROM snowflake.account_usage.storage_usage
WHERE usage_date >= DATEADD(day, -90, CURRENT_DATE())
ORDER BY usage_date DESC;
