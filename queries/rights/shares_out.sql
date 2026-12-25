-- Which shares leave this account, and to whom?
-- Lists the shares of this account, what is in them and which accounts get them.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT s.name AS share_name, s.database_name, s.target_accounts, s.listing_global_name,
       COUNT(DISTINCT g.object_database, g.object_schema, g.object_name) AS objects, s.created_on
FROM snowflake.account_usage.shares s
LEFT JOIN snowflake.account_usage.grants_to_shares g ON g.share_name = s.name AND g.deleted_on IS NULL
WHERE s.deleted_on IS NULL
GROUP BY s.name, s.database_name, s.target_accounts, s.listing_global_name, s.created_on
ORDER BY objects DESC;
