-- In which ways can each user sign in?
-- Shows per user which ways to sign in are set up.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT name, type, disabled, has_password, has_mfa, has_rsa_public_key AS has_key, has_pat, has_workload_identity,
       password_last_set_time, last_success_login
FROM snowflake.account_usage.users
WHERE deleted_on IS NULL
ORDER BY name;
