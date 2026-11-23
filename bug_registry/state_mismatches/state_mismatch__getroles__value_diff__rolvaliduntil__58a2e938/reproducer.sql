-- Reproducer for state_mismatch__getroles__value_diff__rolvaliduntil__58a2e938
-- Signature: STATE_MISMATCH|getRoles|VALUE_DIFF|rolvaliduntil
-- Reduced from V20260922_215151__.sql: 39 -> 2 statements, 15 oracle runs
-- Postgres runs every statement cleanly

CREATE ROLE app_write_role WITH NOLOGIN;

CREATE ROLE hr_manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_write_role VALID UNTIL 'infinity';
