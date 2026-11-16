-- Reproducer for cedar_failure__0a000__insert__not_yet_supported_format_pattern_yyyymmd__2a7454d1
-- Signature: CEDAR_FAILURE|0A000|INSERT|Not yet supported format pattern: YYYYMMDDHH24MISS*error: US*
-- Reduced from V20260702_153600__.sql: 88 -> 3 statements, 165 oracle runs
-- Postgres runs every statement cleanly

CREATE SCHEMA app_core;

CREATE TABLE app_core.organization (
    external_key TEXT,
    name TEXT,
    slug TEXT,
    status TEXT,
    billing_email TEXT,
    created_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ
);

INSERT INTO app_core.organization (
    external_key,
    name,
    slug,
    status,
    billing_email,
    created_at,
    updated_at
)
SELECT
    md5('Acme Corporation' || ':' || to_char(clock_timestamp(), 'YYYYMMDDHH24MISSUS')),
    'Acme Corporation',
    regexp_replace(lower(trim('Acme Corporation')), '[^a-z0-9]+', '-', 'g'),
    'active',
    'billing@acme.example',
    now() - interval '4 days',
    now() - interval '1 day';
