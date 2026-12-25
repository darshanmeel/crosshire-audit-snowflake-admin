-- Which secrets exist, who owns them and how old are they?
-- Lists the stored secrets with owner, age and end of the token. The secret itself is never shown.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT database, schema, name, secret_type, owner, created_on, last_altered_on,
       DATEDIFF(day, last_altered_on, CURRENT_TIMESTAMP()) AS days_unchanged,
       oauth_refresh_token_expiry_timestamp AS token_ends
FROM snowflake.account_usage.secrets
WHERE deleted_on IS NULL
ORDER BY days_unchanged DESC;
