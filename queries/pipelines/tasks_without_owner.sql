-- Which tasks have lost their owner role?
-- Lists tasks whose owner role no longer exists.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE; SHOW

SHOW TASKS IN ACCOUNT;
SELECT "database_name" AS database_name, "schema_name" AS schema_name, "name" AS task, "state" AS state, "schedule" AS schedule
FROM TABLE(RESULT_SCAN(LAST_QUERY_ID()))
WHERE COALESCE("owner", '') = ''
ORDER BY database_name, schema_name, task;
