# Explicit DEFAULT NULL on column not recorded: atthasdef is false in pg_attribute

After `CREATE TABLE employees (identity_card_number VARCHAR(100) DEFAULT NULL)`, pg_attribute reports atthasdef=false for the column, while PostgreSQL 16 reports atthasdef=true. CedarDB appears to drop an explicit NULL default when recording column defaults, so the catalog does not reflect the declared default.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE TABLE employees (
    identity_card_number VARCHAR(100) DEFAULT NULL
);
```

## Catalog difference

`postgres` is the expected value, `cedar` the actual one.

```
pg_attribute: 0 missing in Cedar, 0 extra in Cedar, 1 with different values
  ~ [atthasdef] in {nspname=public, relname=employees, attnum=1, attnotnull=false, atthasdef=true, attidentity=, attgenerated=, attisdropped=false}
      atthasdef: postgres=true, cedar=false
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|pg_attribute|VALUE_DIFF|atthasdef`
- Bug id: `state_mismatch__pg_attribute__value_diff__atthasdef__a430e497`
- Hit by 12 generated migration(s)
- Triage (llm): CedarDB supports column DEFAULT clauses, but for an explicit `DEFAULT NULL` it reports atthasdef=false where PostgreSQL records a default (atthasdef=true). The catalog no longer matches the DDL that was run, so this is wrong catalog content for a supported feature, not a missing feature.

</details>

<!-- bug-signature: state_mismatch__pg_attribute__value_diff__atthasdef__a430e497 -->
