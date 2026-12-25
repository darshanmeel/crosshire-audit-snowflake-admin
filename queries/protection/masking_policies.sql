-- Which masking policies exist, and where are they attached?
-- Lists the masking policies and how many columns each one protects.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT p.policy_catalog AS database_name, p.policy_schema AS schema_name, p.policy_name, p.policy_owner,
       COUNT(r.ref_column_name) AS columns_masked, p.last_altered
FROM snowflake.account_usage.masking_policies p
LEFT JOIN snowflake.account_usage.policy_references r ON r.policy_id = p.policy_id
WHERE p.deleted IS NULL
GROUP BY p.policy_catalog, p.policy_schema, p.policy_name, p.policy_owner, p.last_altered
ORDER BY columns_masked, p.policy_name;
