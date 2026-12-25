-- Which accounts does the organisation have?
-- Lists the accounts of the organization with region and edition.
-- Needs: ORGANIZATION_BILLING_VIEWER, in the organisation account

SELECT account_name, region, edition, is_locked, created_on, comment
FROM snowflake.organization_usage.accounts
WHERE deleted_on IS NULL
ORDER BY account_name;
