# jsonb_build_object drops numeric scale (201.0 -> 201, 0.0 -> 0) in JSON output

For a numeric value such as (v*100.5)::numeric, jsonb_build_object(...) stored into a JSON column loses trailing zeros in the output: 201.0 becomes 201, 402.0 becomes 402, and 0.0 becomes 0. PostgreSQL 16 keeps the scale in the stored text. Numeric scale should be preserved when numerics are serialized to JSON.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE TABLE audit_logs (id SERIAL PRIMARY KEY, payload JSON);
INSERT INTO audit_logs (payload) SELECT jsonb_build_object('calculation_run_id', v, 'derived_order_net_value', (v*100.5)::numeric, 'maximum_discount_applied', (v%3)*0.1, 'total_items_processed', 4) FROM generate_series(1, 4) v;
```

## Catalog difference

`postgres` is the expected value, `cedar` the actual one.

```
tableData: 0 missing in Cedar, 0 extra in Cedar, 3 with different values
  ~ [json] in {table_schema=public, table_name=audit_logs, row_key=2, column_name=payload, json={"calculation_run_id":2,"derived_order_net_value":201.0,"maximum_discount_applied":0.2,"total_items_processed":4}}
      json: postgres={"calculation_run_id":2,"derived_order_net_value":201.0,"maximum_discount_applied":0.2,"total_items_processed":4}, cedar={"calculation_run_id":2,"derived_order_net_value":201,"maximum_discount_applied":0.2,"total_items_processed":4}
  ~ [json] in {table_schema=public, table_name=audit_logs, row_key=3, column_name=payload, json={"calculation_run_id":3,"derived_order_net_value":301.5,"maximum_discount_applied":0.0,"total_items_processed":4}}
      json: postgres={"calculation_run_id":3,"derived_order_net_value":301.5,"maximum_discount_applied":0.0,"total_items_processed":4}, cedar={"calculation_run_id":3,"derived_order_net_value":301.5,"maximum_discount_applied":0,"total_items_processed":4}
  ~ [json] in {table_schema=public, table_name=audit_logs, row_key=4, column_name=payload, json={"calculation_run_id":4,"derived_order_net_value":402.0,"maximum_discount_applied":0.1,"total_items_processed":4}}
      json: postgres={"calculation_run_id":4,"derived_order_net_value":402.0,"maximum_discount_applied":0.1,"total_items_processed":4}, cedar={"calculation_run_id":4,"derived_order_net_value":402,"maximum_discount_applied":0.1,"total_items_processed":4}
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-12-02, compiled on 2026-12-02, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|tableData|VALUE_DIFF|json`
- Bug id: `state_mismatch__tabledata__value_diff__json__58f8ab4a`
- Hit by 1 generated migration(s)
- Triage (llm): jsonb_build_object and the JSON column are supported features, and CedarDB silently drops the display scale of numeric values (201.0 becomes 201, 402.0 becomes 402, 0.0 becomes 0), where PostgreSQL preserves it. The values are numerically equal, so the impact is low, but the stored text differs from PostgreSQL's output for the same statement.

</details>

<!-- bug-signature: state_mismatch__tabledata__value_diff__json__58f8ab4a -->
