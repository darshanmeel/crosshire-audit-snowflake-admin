-- How do the credits split over the services?
-- Shows what the credits of the last 30 days went to, by kind of service.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT service_type, ROUND(SUM(credits_billed), 1) AS credits
FROM snowflake.account_usage.metering_daily_history
WHERE usage_date >= DATEADD(day, -30, CURRENT_DATE())
GROUP BY service_type
ORDER BY credits DESC;
