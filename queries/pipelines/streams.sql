-- Which streams are out of date?
-- Lists the streams, and until when each one can still be read.
-- Needs: Any role; shows only what the role can see

SHOW STREAMS IN ACCOUNT;
SELECT "database_name" AS database_name, "schema_name" AS schema_name, "name" AS stream, "table_name" AS source,
       "stale" AS stale, "stale_after" AS readable_until, "owner" AS owner
FROM TABLE(RESULT_SCAN(LAST_QUERY_ID()))
ORDER BY readable_until;
