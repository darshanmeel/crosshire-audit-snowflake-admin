-- Which columns does each table have?
-- Lists all columns with type and comment, as a data dictionary.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT table_catalog AS database_name, table_schema AS schema_name, table_name, ordinal_position AS position,
       column_name, data_type, is_nullable, comment
FROM snowflake.account_usage.columns
WHERE deleted IS NULL
  AND table_schema <> 'INFORMATION_SCHEMA'
ORDER BY database_name, schema_name, table_name, position;
