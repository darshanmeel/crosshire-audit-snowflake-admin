-- Which backups exist, and how big are they?
-- Lists the backup sets, what they protect and how large they are.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT s.name AS backup_set, s.object_kind, s.object_catalog_name AS database_name, s.object_schema_name AS schema_name,
       s.object_name, s.created, COUNT(u.backup_id) AS backups,
       ROUND(SUM(u.incremental_bytes_from_previous_backup) / POWER(1024, 3), 2) AS gb
FROM snowflake.account_usage.backup_sets s
LEFT JOIN snowflake.account_usage.backup_storage_usage u ON u.backup_set_id = s.id
WHERE s.deleted IS NULL
GROUP BY s.name, s.object_kind, s.object_catalog_name, s.object_schema_name, s.object_name, s.created
ORDER BY gb DESC NULLS LAST;
