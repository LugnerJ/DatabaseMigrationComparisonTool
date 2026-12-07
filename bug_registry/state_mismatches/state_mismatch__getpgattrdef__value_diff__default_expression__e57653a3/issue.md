# pg_attrdef renders TIMESTAMPTZ default now() + INTERVAL '30 days' differently than PostgreSQL

For `end_date TIMESTAMPTZ DEFAULT (now() + INTERVAL '30 days')`, PostgreSQL 16 reports the default expression as `now + '30 days'` in pg_attrdef, while CedarDB reports `now + interval '30 days'`. The default behaves identically, so this is cosmetic, but tools comparing catalog text will flag it. Low priority: align the deparse of interval literals with PostgreSQL's format.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE TABLE promotions (
    end_date TIMESTAMPTZ DEFAULT (now() + INTERVAL '30 days')
);
```

## Catalog difference

`postgres` is the expected value, `cedar` the actual one.

```
getPgAttrDef: 0 missing in Cedar, 0 extra in Cedar, 1 with different values
  ~ [default_expression] in {nspname=public, relname=promotions, attname=end_date, default_expression=now + '30 days'}
      default_expression: postgres=now + '30 days', cedar=now + interval '30 days'
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-12-02, compiled on 2026-12-02, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|getPgAttrDef|VALUE_DIFF|default_expression`
- Bug id: `state_mismatch__getpgattrdef__value_diff__default_expression__e57653a3`
- Hit by 19 generated migration(s)
- Triage (llm): CedarDB stores the default correctly, but its pg_attrdef text for the same definition differs from PostgreSQL's deparse (`now + interval '30 days'` vs `now + '30 days'`). The two expressions are semantically equivalent, so this is a low-severity catalog rendering mismatch rather than a functional error.

</details>

<!-- bug-signature: state_mismatch__getpgattrdef__value_diff__default_expression__e57653a3 -->
