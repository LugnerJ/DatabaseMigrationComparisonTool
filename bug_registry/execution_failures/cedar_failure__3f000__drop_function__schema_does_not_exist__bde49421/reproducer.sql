-- Reproducer for cedar_failure__3f000__drop_function__schema_does_not_exist__bde49421
-- Signature: CEDAR_FAILURE|3F000|DROP FUNCTION|schema "?" does not exist
-- Reduced from V20261112_145445__.sql: 85 -> 1 statements, 7 oracle runs
-- Postgres runs every statement cleanly

DROP FUNCTION IF EXISTS app_core.fn_order_total(bigint);
