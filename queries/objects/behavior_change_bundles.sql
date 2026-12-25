-- Which Snowflake behaviour changes are on or off here?
-- Lists the coming changes in how Snowflake works, and whether they are already on.
-- Needs: Not named in the documentation; try ACCOUNTADMIN

SELECT b.value:name::VARCHAR AS bundle, b.value:isDefault::BOOLEAN AS on_by_default, b.value:isEnabled::BOOLEAN AS is_on
FROM (SELECT PARSE_JSON(SYSTEM$SHOW_ACTIVE_BEHAVIOR_CHANGE_BUNDLES()) AS list) l,
     LATERAL FLATTEN(input => l.list) b
ORDER BY bundle;
