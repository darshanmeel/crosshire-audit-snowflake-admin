-- When did each pipe last load a file?
-- Lists the pipes with the time of their last loaded file.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT p.pipe_catalog AS database_name, p.pipe_schema AS schema_name, p.pipe_name, p.pipe_owner AS owner,
       p.created, MAX(c.last_load_time) AS last_file
FROM snowflake.account_usage.pipes p
LEFT JOIN snowflake.account_usage.copy_history c
       ON c.pipe_name = p.pipe_name AND c.pipe_schema_name = p.pipe_schema AND c.pipe_catalog_name = p.pipe_catalog
WHERE p.deleted IS NULL
GROUP BY p.pipe_catalog, p.pipe_schema, p.pipe_name, p.pipe_owner, p.created
ORDER BY last_file NULLS FIRST;
