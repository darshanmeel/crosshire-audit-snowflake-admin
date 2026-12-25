-- Which databases come from another account?
-- Lists the databases that come from another account.
-- Needs: Any role; shows only what the role can see

SHOW DATABASES;
SELECT "name" AS database_name, "origin" AS origin, "owner" AS owner, "created_on" AS since
FROM TABLE(RESULT_SCAN(LAST_QUERY_ID()))
WHERE "kind" = 'IMPORTED DATABASE'
ORDER BY database_name;
