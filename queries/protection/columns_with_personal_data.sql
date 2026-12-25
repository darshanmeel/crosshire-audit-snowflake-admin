-- Which columns hold personal data?
-- Lists columns that Snowflake marked as personal data.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT object_database, object_schema, object_name, column_name,
       MAX(IFF(tag_name = 'SEMANTIC_CATEGORY', tag_value, NULL)) AS kind_of_data,
       MAX(IFF(tag_name = 'PRIVACY_CATEGORY', tag_value, NULL)) AS privacy
FROM snowflake.account_usage.tag_references
WHERE object_deleted IS NULL
  AND tag_name IN ('SEMANTIC_CATEGORY', 'PRIVACY_CATEGORY')
  AND column_name IS NOT NULL
GROUP BY object_database, object_schema, object_name, column_name
ORDER BY object_database, object_schema, object_name, column_name;
