-- Reproducer for cedar_failure__42883__in_transaction_insert__unknown_function_or_overload_sha256_byte__dd7afa46
-- Signature: CEDAR_FAILURE|42883|IN TRANSACTION: INSERT|unknown function or overload sha256(bytea)
-- Reduced from V20260929_114116__.sql: 47 -> 3 statements, 136 oracle runs
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE TABLE organizations (
    id UUID,
    name VARCHAR(255)
);

CREATE TABLE app_users (
    organization_id UUID,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    password_hash VARCHAR(255),
    role VARCHAR(50)
);

INSERT INTO app_users (organization_id, first_name, last_name, email, password_hash, role)
SELECT
    id,
    split_part(name, ' ', 1) || 'Admin',
    'Superuser',
    lower(split_part(name, ' ', 1)) || '.admin@' || replace(lower(name), ' ', '') || '.com',
    encode(sha256('iAmAHighlySecure!Password!1'::bytea), 'hex'),
    'admin'
FROM organizations;
