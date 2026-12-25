-- Which prices do we pay?
-- Shows the price you pay now for each kind of usage.
-- Needs: ORGANIZATION_BILLING_VIEWER, in the organisation account

SELECT account_name, service_type, usage_type, effective_rate, currency, date AS valid_on
FROM snowflake.organization_usage.rate_sheet_daily
QUALIFY ROW_NUMBER() OVER (PARTITION BY account_name, service_type, usage_type ORDER BY date DESC) = 1
ORDER BY account_name, service_type, usage_type;
