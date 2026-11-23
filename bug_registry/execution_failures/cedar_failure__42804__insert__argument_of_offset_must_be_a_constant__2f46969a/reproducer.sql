-- Reproducer for cedar_failure__42804__insert__argument_of_offset_must_be_a_constant__2f46969a
-- Signature: CEDAR_FAILURE|42804|INSERT|argument of OFFSET must be a constant
-- Reduced from V20260702_154709__.sql: 64 -> 5 statements, 224 oracle runs
-- Postgres runs every statement cleanly

CREATE SCHEMA enterprise_core;

CREATE TABLE enterprise_core.tenants (
    tenant_id BIGSERIAL,
    tenant_code VARCHAR(30)
);

CREATE TABLE enterprise_core.app_users (
    user_id BIGSERIAL,
    tenant_id BIGINT,
    user_status VARCHAR(25)
);

CREATE TABLE enterprise_core.departments (
    tenant_id BIGINT,
    department_code VARCHAR(40),
    department_name VARCHAR(180),
    manager_user_id BIGINT,
    budget_amount NUMERIC(14,2),
    is_operational BOOLEAN
);

INSERT INTO enterprise_core.departments (tenant_id, department_code, department_name, manager_user_id, budget_amount, is_operational)
SELECT
    t.tenant_id,
    'DEP-' || UPPER(SUBSTRING(t.tenant_code FROM 1 FOR 2)) || '-' || LPAD(s.n::TEXT, 3, '0'),
    CASE WHEN s.n = 1 THEN 'Operations and Logistics' WHEN s.n = 2 THEN 'Sales and Commercial Excellence' ELSE 'Finance and Corporate Planning' END,
    u.user_id,
    (100000.00 + s.n * 17500.25)::NUMERIC(14,2),
    TRUE
FROM enterprise_core.tenants t
CROSS JOIN LATERAL (SELECT generate_series(1, 3) AS n) s
JOIN LATERAL (
    SELECT au.user_id
    FROM enterprise_core.app_users au
    WHERE au.tenant_id = t.tenant_id AND au.user_status = 'active'
    ORDER BY au.user_id
    LIMIT 1 OFFSET s.n - 1
) u ON TRUE;
