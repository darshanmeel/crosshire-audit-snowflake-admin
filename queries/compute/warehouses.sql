-- Which warehouses exist, and how are they set?
-- Lists the warehouses with size, state and the time after which they stop.
-- Needs: Any role; shows only what the role can see

SHOW WAREHOUSES;
SELECT "name" AS warehouse, "state" AS state, "size" AS size, "min_cluster_count" AS min_clusters,
       "max_cluster_count" AS max_clusters, "auto_suspend" AS auto_suspend, "auto_resume" AS auto_resume,
       "owner" AS owner, "comment" AS comment
FROM TABLE(RESULT_SCAN(LAST_QUERY_ID()))
ORDER BY warehouse;
