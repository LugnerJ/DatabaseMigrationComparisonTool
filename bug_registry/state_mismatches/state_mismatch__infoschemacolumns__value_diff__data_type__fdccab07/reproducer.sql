-- Reproducer for state_mismatch__infoschemacolumns__value_diff__data_type__fdccab07
-- Signature: STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|data_type
-- Reduced from V20260720_161919__.sql: 56 -> 6 statements mechanically, then refined with LLM to 2 statements, 67 oracle runs, 20 LLM calls (9 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE p(n VARCHAR);

CREATE VIEW customer_revenue_summary AS SELECT COALESCE(n,'')most_purchased_product FROM p;
