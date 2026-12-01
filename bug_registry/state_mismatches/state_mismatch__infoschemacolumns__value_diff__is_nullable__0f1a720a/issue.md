# CREATE TABLE AS copies NOT NULL from source column; PostgreSQL leaves it nullable

After `CREATE TABLE employees (id SERIAL)` and `CREATE TABLE archive_employees AS SELECT * FROM employees WHERE 1=0`, CedarDB marks archive_employees.id as NOT NULL (attnotnull=true, is_nullable=NO), while PostgreSQL 16 reports it as nullable (attnotnull=false, is_nullable=YES). CREATE TABLE AS should create columns with only the source types and not inherit NOT NULL constraints.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE TABLE employees (
    id SERIAL
);
CREATE TABLE archive_employees AS SELECT * FROM employees WHERE 1=0;
```

## Catalog differences

`postgres` is the expected value, `cedar` the actual one.

```
[STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|is_nullable]
infoSchemaColumns: 0 missing in Cedar, 0 extra in Cedar, 1 with different values
  ~ [is_nullable] in {table_catalog=postgres, table_schema=public, table_name=archive_employees, column_name=id, ordinal_position=1, is_nullable=YES, character_maximum_length=null, numeric_precision_radix=2, numeric_scale=0, datetime_precision=null, interval_type=null, interval_precision=null, character_set_catalog=null, character_set_schema=null, character_set_name=null, domain_catalog=null, domain_schema=null, domain_name=null, udt_catalog=postgres, udt_schema=pg_catalog, udt_name=int4, scope_catalog=null, scope_schema=null, scope_name=null, maximum_cardinality=null, dtd_identifier=1, is_self_referencing=NO, is_identity=NO, is_generated=NEVER, generation_expression=null, is_updatable=YES}
      is_nullable: postgres=YES, cedar=NO

[STATE_MISMATCH|pg_attribute|VALUE_DIFF|attnotnull]
pg_attribute: 0 missing in Cedar, 0 extra in Cedar, 1 with different values
  ~ [attnotnull] in {nspname=public, relname=archive_employees, attnum=1, attnotnull=false, atthasdef=false, attidentity=, attgenerated=, attisdropped=false}
      attnotnull: postgres=false, cedar=true
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|is_nullable`
- Bug id: `state_mismatch__infoschemacolumns__value_diff__is_nullable__0f1a720a`
- Hit by 2 generated migration(s)
- The reproducer also produces these signatures, very likely the same bug:
  - `STATE_MISMATCH|pg_attribute|VALUE_DIFF|attnotnull` (`state_mismatch__pg_attribute__value_diff__attnotnull__40caf0e0`, 2 migration(s))
- Triage (llm): CedarDB does support CREATE TABLE AS and NOT NULL tracking, but it copies the NOT NULL flag from the source column into the new table. PostgreSQL's CREATE TABLE AS does not carry NOT NULL constraints, so the catalog flag is wrong.

</details>

<!-- bug-signature: state_mismatch__infoschemacolumns__value_diff__is_nullable__0f1a720a -->
<!-- bug-signature: state_mismatch__pg_attribute__value_diff__attnotnull__40caf0e0 -->
