-- Who can sign in with only a password?
-- Lists active people who have a password but no second factor.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT name, email, has_password, has_mfa, last_success_login
FROM snowflake.account_usage.users
WHERE deleted_on IS NULL
  AND LOWER(TO_VARCHAR(disabled)) = 'false'
  AND has_password
  AND NOT COALESCE(has_mfa, FALSE)
  AND COALESCE(type, 'PERSON') = 'PERSON'
ORDER BY last_success_login DESC NULLS LAST;
