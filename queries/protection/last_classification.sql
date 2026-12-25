-- When was each table last checked for personal data?
-- Shows for each table when Snowflake last looked for personal data in it.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT t.table_catalog AS database_name, t.table_schema AS schema_name, t.table_name, t.row_count,
       c.status, c.last_classified_on
FROM snowflake.account_usage.tables t
LEFT JOIN snowflake.account_usage.data_classification_latest c ON c.table_id = t.table_id
WHERE t.deleted IS NULL
  AND t.table_type = 'BASE TABLE'
  AND t.table_schema <> 'INFORMATION_SCHEMA'
ORDER BY c.last_classified_on NULLS FIRST, t.row_count DESC;
