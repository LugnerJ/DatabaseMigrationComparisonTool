-- Reproducer for state_mismatch__secondrun_privilegeenforcement__extra_rows__6566ac0f
-- Signature: STATE_MISMATCH|secondRun:privilegeEnforcement|EXTRA_ROWS|
-- Reduced from V20261117_144921_3__.sql: 128 -> 4 statements, 84 oracle runs
-- Postgres runs every statement cleanly
-- Run twice in a row: the difference shows up in the second run

DROP TABLE IF EXISTS audit_logs;

CREATE TABLE audit_logs (
    action_type VARCHAR(50),
    changed_by VARCHAR(100)
);

CREATE USER billing_service WITH PASSWORD 'iAmAHighlySecure!Password!1';

ALTER TABLE audit_logs ALTER COLUMN changed_by SET NOT NULL;
