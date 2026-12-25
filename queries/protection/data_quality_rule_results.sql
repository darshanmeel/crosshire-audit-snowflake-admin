-- Which data quality rules exist, and do they run?
-- Lists the data quality rules, the table each one watches and its schedule.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT ref_database_name AS database_name, ref_schema_name AS schema_name, ref_entity_name AS table_name,
       metric_name AS rule, ref_arguments AS on_columns, schedule, schedule_status
FROM snowflake.account_usage.data_metric_function_references
ORDER BY database_name, schema_name, table_name, rule;
