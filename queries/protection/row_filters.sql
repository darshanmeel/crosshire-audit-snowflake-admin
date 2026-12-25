-- Which tables have a row filter?
-- Lists the tables whose rows are filtered per person, and by which policy.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT ref_database_name AS database_name, ref_schema_name AS schema_name, ref_entity_name AS table_name,
       policy_name, ref_arg_column_names AS depends_on, policy_status
FROM snowflake.account_usage.policy_references
WHERE policy_kind = 'ROW_ACCESS_POLICY'
ORDER BY database_name, schema_name, table_name;
