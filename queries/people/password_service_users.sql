-- Which service users sign in with a password?
-- Lists users of programs that can still sign in with a password.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT name, type, has_password, has_rsa_public_key AS has_key, owner, last_success_login
FROM snowflake.account_usage.users
WHERE deleted_on IS NULL
  AND has_password
  AND type IN ('SERVICE', 'LEGACY_SERVICE')
ORDER BY last_success_login DESC NULLS LAST;
