-- Which container services are running?
-- Lists the container services with state, owner and compute pool.
-- Needs: Any role; shows only what the role can see

SHOW SERVICES IN ACCOUNT;
SELECT "database_name" AS database_name, "schema_name" AS schema_name, "name" AS service, "status" AS status,
       "compute_pool" AS compute_pool, "owner" AS owner, "created_on" AS created_on
FROM TABLE(RESULT_SCAN(LAST_QUERY_ID()))
ORDER BY status, service;
