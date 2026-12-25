-- What does the Snowflake Trust Center report?
-- Lists what the Trust Center of Snowflake found, the newest result of each scanner.
-- Needs: Read access to SNOWFLAKE.ACCOUNT_USAGE

SELECT severity, state, scanner_id, at_risk_entity_count AS at_risk, created_on
FROM snowflake.account_usage.trust_center_findings
QUALIFY ROW_NUMBER() OVER (PARTITION BY scanner_id ORDER BY created_on DESC) = 1
ORDER BY DECODE(severity, 'CRITICAL', 1, 'HIGH', 2, 'MEDIUM', 3, 4), at_risk DESC;
