-- On which tables is Search Optimization on?
-- Lists the tables with search optimization and how far it is built.
-- Needs: Any role; shows only what the role can see

SHOW TABLES IN ACCOUNT;
SELECT "database_name" AS database_name, "schema_name" AS schema_name, "name" AS table_name,
       "search_optimization_progress" AS percent_built,
       ROUND("search_optimization_bytes" / POWER(1024, 3), 2) AS index_gb
FROM TABLE(RESULT_SCAN(LAST_QUERY_ID()))
WHERE "search_optimization" = 'ON'
ORDER BY index_gb DESC;
