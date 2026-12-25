-- Is there a time limit for queries?
-- Shows after how many seconds a query is stopped, for the account and for waiting queries.
-- Needs: An admin role

SHOW PARAMETERS LIKE 'STATEMENT%TIMEOUT_IN_SECONDS' IN ACCOUNT;
SELECT "key" AS setting, "value" AS seconds, "default" AS default_seconds, "level" AS set_at
FROM TABLE(RESULT_SCAN(LAST_QUERY_ID()))
ORDER BY setting;
