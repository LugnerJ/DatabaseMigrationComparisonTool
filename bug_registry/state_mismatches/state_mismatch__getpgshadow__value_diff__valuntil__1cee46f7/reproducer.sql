-- Reproducer for state_mismatch__getpgshadow__value_diff__valuntil__1cee46f7
-- Signature: STATE_MISMATCH|getPgShadow|VALUE_DIFF|valuntil
-- Reduced from V20260922_215151__.sql: 39 -> 2 statements, 15 oracle runs
-- Postgres runs every statement cleanly

CREATE ROLE app_write_role WITH NOLOGIN;

CREATE ROLE hr_manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_write_role VALID UNTIL 'infinity';
