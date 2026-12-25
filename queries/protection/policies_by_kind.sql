-- How many tables carry a policy, by kind?
-- Counts for each kind of policy how many objects and columns it is set on.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT policy_kind, policy_status, COUNT(DISTINCT policy_id) AS policies,
       COUNT(DISTINCT ref_database_name, ref_schema_name, ref_entity_name) AS objects,
       COUNT(ref_column_name) AS columns
FROM snowflake.account_usage.policy_references
GROUP BY policy_kind, policy_status
ORDER BY policy_kind;
