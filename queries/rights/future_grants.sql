-- Which rights will new tables get by themselves?
-- Lists the rights that new objects of one database get by themselves. Put your database into the first line.
-- Needs: MANAGE GRANTS

SHOW FUTURE GRANTS IN DATABASE my_db;
SELECT "grantee_name" AS role_name, "privilege" AS privilege, "grant_on" AS object_kind, "name" AS place,
       "created_on" AS since
FROM TABLE(RESULT_SCAN(LAST_QUERY_ID()))
ORDER BY role_name, object_kind;
