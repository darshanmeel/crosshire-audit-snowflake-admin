-- How many databases, tables, views and users are there?
-- Counts databases, schemas, tables, views, users, roles and more.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT 'databases' AS kind, COUNT(*) AS objects FROM snowflake.account_usage.databases WHERE deleted IS NULL
UNION ALL SELECT 'schemas', COUNT(*) FROM snowflake.account_usage.schemata WHERE deleted IS NULL
UNION ALL SELECT 'tables', COUNT(*) FROM snowflake.account_usage.tables WHERE deleted IS NULL AND table_type = 'BASE TABLE'
UNION ALL SELECT 'views', COUNT(*) FROM snowflake.account_usage.views WHERE deleted IS NULL
UNION ALL SELECT 'stages', COUNT(*) FROM snowflake.account_usage.stages WHERE deleted IS NULL
UNION ALL SELECT 'pipes', COUNT(*) FROM snowflake.account_usage.pipes WHERE deleted IS NULL
UNION ALL SELECT 'functions', COUNT(*) FROM snowflake.account_usage.functions WHERE deleted IS NULL
UNION ALL SELECT 'procedures', COUNT(*) FROM snowflake.account_usage.procedures WHERE deleted IS NULL
UNION ALL SELECT 'users', COUNT(*) FROM snowflake.account_usage.users WHERE deleted_on IS NULL
UNION ALL SELECT 'roles', COUNT(*) FROM snowflake.account_usage.roles WHERE deleted_on IS NULL
ORDER BY objects DESC;
