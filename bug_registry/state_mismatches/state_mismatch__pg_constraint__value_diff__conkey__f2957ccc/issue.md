# Incorrect column index order in pg_constraint for multi-column CHECK constraint

The 'conkey' array in pg_constraint reports the column indices in reverse order ({2,1}) compared to PostgreSQL ({1,2}) for a multi-column CHECK constraint.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE SCHEMA app_core;
CREATE TABLE app_core.inventory_batches (
    quantity_on_hand NUMERIC(18,4),
    quantity_reserved NUMERIC(18,4),
    CONSTRAINT inventory_batches_qty_chk CHECK (quantity_on_hand >= 0 AND quantity_reserved >= 0 AND quantity_reserved <= quantity_on_hand)
);
```

## Catalog difference

`postgres` is the expected value, `cedar` the actual one.

```
pg_constraint: 0 missing in Cedar, 0 extra in Cedar, 1 with different values
  ~ [conkey] in {schema_name=app_core, conname=inventory_batches_qty_chk, contype=c, table_name=inventory_batches, condeferrable=false, condeferred=false, convalidated=true, confupdtype= , confdeltype= , confmatchtype= , conislocal=true, coninhcount=0, conkey={1,2}, confkey=null, confdelsetcols=null}
      conkey: postgres={1,2}, cedar={2,1}
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|pg_constraint|VALUE_DIFF|conkey`
- Bug id: `state_mismatch__pg_constraint__value_diff__conkey__f2957ccc`
- Hit by 1 generated migration(s)
- Triage (llm): The column indices in the check constraint are swapped in the catalog compared to PostgreSQL, which is an implementation error rather than a missing feature.

</details>

<!-- bug-signature: state_mismatch__pg_constraint__value_diff__conkey__f2957ccc -->
