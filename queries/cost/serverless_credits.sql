-- How many credits do the serverless services use per day?
-- Shows the credits per day of everything that runs without a warehouse.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT usage_date, service_type, ROUND(SUM(credits_billed), 2) AS credits
FROM snowflake.account_usage.metering_daily_history
WHERE usage_date >= DATEADD(day, -30, CURRENT_DATE())
  AND service_type NOT IN ('WAREHOUSE_METERING', 'WAREHOUSE_METERING_READER')
GROUP BY usage_date, service_type
ORDER BY usage_date DESC, credits DESC;
