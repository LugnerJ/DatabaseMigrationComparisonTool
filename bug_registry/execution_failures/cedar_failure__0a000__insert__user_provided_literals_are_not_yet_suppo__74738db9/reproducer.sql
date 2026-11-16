-- Reproducer for cedar_failure__0a000__insert__user_provided_literals_are_not_yet_suppo__74738db9
-- Signature: CEDAR_FAILURE|0A000|INSERT|User provided literals are not yet supported: YYYY*error*_MM_DD_HH24_MI_SS_MS
-- Reduced from V20260702_155302__.sql: 72 -> 3 statements, 105 oracle runs
-- Postgres runs every statement cleanly

CREATE SCHEMA enterprise;

CREATE TABLE enterprise.tenant (
    tenant_code VARCHAR(40),
    tenant_name VARCHAR(200),
    slug VARCHAR(260),
    billing_email VARCHAR(320),
    status VARCHAR(24)
);

INSERT INTO enterprise.tenant (
    tenant_code,
    tenant_name,
    slug,
    billing_email,
    status
) VALUES
(
    'NA_MAIN',
    'North America Main Holdings',
    LOWER(REGEXP_REPLACE('North America Main Holdings' || '_' || TO_CHAR(CLOCK_TIMESTAMP(), 'YYYY_MM_DD_HH24_MI_SS_MS'), '[^a-zA-Z0-9]+', '_', 'g')),
    'billing-na-main@example.com',
    'active'
),
(
    'EU_MAIN',
    'Europe Main Operations',
    LOWER(REGEXP_REPLACE('Europe Main Operations' || '_' || TO_CHAR(CLOCK_TIMESTAMP(), 'YYYY_MM_DD_HH24_MI_SS_MS'), '[^a-zA-Z0-9]+', '_', 'g')),
    'billing-eu-main@example.com',
    'active'
);
