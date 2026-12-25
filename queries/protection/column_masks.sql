-- Which columns have a mask?
-- Lists the columns that are masked, and by which policy.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT ref_database_name AS database_name, ref_schema_name AS schema_name, ref_entity_name AS table_name,
       ref_column_name AS column_name, policy_name, policy_status, tag_name AS set_by_tag
FROM snowflake.account_usage.policy_references
WHERE policy_kind = 'MASKING_POLICY'
ORDER BY database_name, schema_name, table_name, column_name;
