-- What did each day cost in money?
-- Shows the cost per day in the currency of your contract.
-- Needs: ORGANIZATION_BILLING_VIEWER, in the organisation account

SELECT usage_date, service_type, currency, ROUND(SUM(usage_in_currency), 2) AS cost
FROM snowflake.organization_usage.usage_in_currency_daily
WHERE usage_date >= DATEADD(day, -30, CURRENT_DATE())
GROUP BY usage_date, service_type, currency
ORDER BY usage_date DESC, cost DESC;
