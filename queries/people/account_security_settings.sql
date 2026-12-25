-- How are the security settings of the account set?
-- Shows the account settings for network access, sign-in and data leaving the account.
-- Needs: An admin role

SHOW PARAMETERS IN ACCOUNT;
SELECT "key" AS setting, "value" AS value, "default" AS default_value, "description" AS meaning
FROM TABLE(RESULT_SCAN(LAST_QUERY_ID()))
WHERE "key" IN ('NETWORK_POLICY', 'PREVENT_UNLOAD_TO_INLINE_URL', 'REQUIRE_STORAGE_INTEGRATION_FOR_STAGE_CREATION',
                'REQUIRE_STORAGE_INTEGRATION_FOR_STAGE_OPERATION', 'CLIENT_ENCRYPTION_KEY_SIZE',
                'PERIODIC_DATA_REKEYING', 'ALLOW_ID_TOKEN')
ORDER BY setting;
