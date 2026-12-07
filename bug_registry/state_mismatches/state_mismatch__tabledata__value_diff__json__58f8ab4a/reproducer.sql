-- Reproducer for state_mismatch__tabledata__value_diff__json__58f8ab4a
-- Signature: STATE_MISMATCH|tableData|VALUE_DIFF|json
-- Reduced from V20260720_231234__.sql: 43 -> 7 statements mechanically, then refined with LLM to 2 statements, 72 oracle runs, 20 LLM calls (1 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE audit_logs (id SERIAL PRIMARY KEY, payload JSON);

INSERT INTO audit_logs (payload) SELECT jsonb_build_object('calculation_run_id', v, 'derived_order_net_value', (v*100.5)::numeric, 'maximum_discount_applied', (v%3)*0.1, 'total_items_processed', 4) FROM generate_series(1, 4) v;
