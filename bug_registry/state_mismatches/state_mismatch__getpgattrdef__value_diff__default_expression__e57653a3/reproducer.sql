-- Reproducer for state_mismatch__getpgattrdef__value_diff__default_expression__e57653a3
-- Signature: STATE_MISMATCH|getPgAttrDef|VALUE_DIFF|default_expression
-- Reduced from V20260702_192643__.sql: 45 -> 1 statements, 21 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE promotions (
    end_date TIMESTAMPTZ DEFAULT (now() + INTERVAL '30 days')
);
