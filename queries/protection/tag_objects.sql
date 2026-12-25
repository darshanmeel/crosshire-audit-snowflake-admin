-- Which databases, tables and columns carry each tag?
-- Lists every tagged object and column with the value of the tag.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT tag_name, tag_value, domain AS object_kind, object_database, object_schema, object_name, column_name
FROM snowflake.account_usage.tag_references
WHERE object_deleted IS NULL
ORDER BY tag_name, tag_value, object_database, object_schema, object_name, column_name;
