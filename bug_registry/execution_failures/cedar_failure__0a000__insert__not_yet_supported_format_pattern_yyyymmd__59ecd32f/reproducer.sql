-- Reproducer for cedar_failure__0a000__insert__not_yet_supported_format_pattern_yyyymmd__59ecd32f
-- Signature: CEDAR_FAILURE|0A000|INSERT|Not yet supported format pattern: YYYYMMDDHH24MISS*error: MS*
-- Reduced from V20260702_150415__.sql: 135 -> 3 statements, 115 oracle runs
-- Postgres runs every statement cleanly

CREATE SCHEMA IF NOT EXISTS app_data;

CREATE TABLE app_data.tenants (
    tenant_code VARCHAR(40),
    tenant_name VARCHAR(200),
    billing_email VARCHAR(320),
    metadata JSON,
    external_reference TEXT DEFAULT concat(
        'TEN-',
        to_char(clock_timestamp(), 'YYYYMMDDHH24MISSMS'),
        '-',
        substr(md5(random()::text || clock_timestamp()::text || pg_backend_pid()::text), 1, 12)
    )
);

INSERT INTO app_data.tenants (tenant_code, tenant_name, billing_email, metadata)
VALUES (
    'acme',
    'Acme Corporation',
    'billing@acme.example',
    json_build_object(
        'plan', 'enterprise',
        'region', 'us-east-1',
        'features', json_build_array('projects', 'tasks', 'api_tokens', 'advanced_reporting'),
        'limits', json_build_object('users', 1000, 'projects', 500, 'storage_gb', 2000)
    )
);
