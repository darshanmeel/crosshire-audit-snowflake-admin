-- Which tags are in use, and how often?
-- Lists the tags, their allowed values and how many objects carry them.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT t.tag_database, t.tag_schema, t.tag_name, t.allowed_values, COUNT(r.object_name) AS objects
FROM snowflake.account_usage.tags t
LEFT JOIN snowflake.account_usage.tag_references r ON r.tag_id = t.tag_id AND r.object_deleted IS NULL
WHERE t.deleted IS NULL
GROUP BY t.tag_database, t.tag_schema, t.tag_name, t.allowed_values
ORDER BY objects DESC;
