-- Which view is built on which table?
-- Lists which view or function is built on which table.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT referenced_database || '.' || referenced_schema || '.' || referenced_object_name AS source,
       referenced_object_domain AS source_kind,
       referencing_database || '.' || referencing_schema || '.' || referencing_object_name AS built_on_it,
       referencing_object_domain AS kind
FROM snowflake.account_usage.object_dependencies
ORDER BY source, built_on_it;
