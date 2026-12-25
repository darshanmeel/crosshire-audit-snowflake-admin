-- Which roles have a direct right on this table?
-- Lists the roles with a direct right on one table. Put your table name into the first line.
-- Needs: Any role; shows only what the role can see

SHOW GRANTS ON TABLE my_db.my_schema.my_table;
SELECT "grantee_name" AS role_name, "privilege" AS privilege, "grant_option" AS may_pass_on,
       "granted_by" AS granted_by, "created_on" AS since
FROM TABLE(RESULT_SCAN(LAST_QUERY_ID()))
ORDER BY role_name, privilege;
