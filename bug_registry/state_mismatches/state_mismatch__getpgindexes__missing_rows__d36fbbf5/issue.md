# Auto-generated UNIQUE constraint name not truncated to 63 bytes like PostgreSQL

For CREATE TABLE with a multi-column UNIQUE constraint whose auto-generated name exceeds 63 bytes, PostgreSQL names the index/constraint `customer_addresses_customer_id_address_type_address_line_on_key`, but CedarDB names it `customer_addresses_customer_id_address_type_address_line_one_postal_code_key`. This name difference propagates to pg_class, pg_index, pg_attribute, and the information_schema views, and it can make names that PostgreSQL would clash on not clash in CedarDB.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE TABLE customer_addresses (
    customer_id bigint,
    address_type varchar(20),
    address_line_one varchar(200),
    postal_code varchar(30),
    UNIQUE (customer_id, address_type, address_line_one, postal_code)
);
```

## Catalog differences

`postgres` is the expected value, `cedar` the actual one.

```
[STATE_MISMATCH|getPGIndexes|MISSING_ROWS|]
getPGIndexes: 1 missing in Cedar, 0 extra in Cedar, 0 with different values
  - only in Postgres: {schemaname=public, tablename=customer_addresses, indexname=customer_addresses_customer_id_address_type_address_line_on_key, tablespace=null}

[STATE_MISMATCH|getPGIndexes|EXTRA_ROWS|]
getPGIndexes: 0 missing in Cedar, 1 extra in Cedar, 0 with different values
  + only in Cedar:    {schemaname=public, tablename=customer_addresses, indexname=customer_addresses_customer_id_address_type_address_line_one_postal_code_key, tablespace=null}

[STATE_MISMATCH|infoSchemaConstraintColumnUsage|MISSING_ROWS|]
infoSchemaConstraintColumnUsage: 4 missing in Cedar, 0 extra in Cedar, 0 with different values
  - only in Postgres: {table_catalog=postgres, table_schema=public, table_name=customer_addresses, column_name=address_line_one, constraint_catalog=postgres, constraint_schema=public, constraint_name=customer_addresses_customer_id_address_type_address_line_on_key}
  - only in Postgres: {table_catalog=postgres, table_schema=public, table_name=customer_addresses, column_name=address_type, constraint_catalog=postgres, constraint_schema=public, constraint_name=customer_addresses_customer_id_address_type_address_line_on_key}
  - only in Postgres: {table_catalog=postgres, table_schema=public, table_name=customer_addresses, column_name=customer_id, constraint_catalog=postgres, constraint_schema=public, constraint_name=customer_addresses_customer_id_address_type_address_line_on_key}
  - only in Postgres: {table_catalog=postgres, table_schema=public, table_name=customer_addresses, column_name=postal_code, constraint_catalog=postgres, constraint_schema=public, constraint_name=customer_addresses_customer_id_address_type_address_line_on_key}

[STATE_MISMATCH|infoSchemaConstraintColumnUsage|EXTRA_ROWS|]
infoSchemaConstraintColumnUsage: 0 missing in Cedar, 4 extra in Cedar, 0 with different values
  + only in Cedar:    {table_catalog=postgres, table_schema=public, table_name=customer_addresses, column_name=address_line_one, constraint_catalog=postgres, constraint_schema=public, constraint_name=customer_addresses_customer_id_address_type_address_line_one_postal_code_key}
  + only in Cedar:    {table_catalog=postgres, table_schema=public, table_name=customer_addresses, column_name=address_type, constraint_catalog=postgres, constraint_schema=public, constraint_name=customer_addresses_customer_id_address_type_address_line_one_postal_code_key}
  + only in Cedar:    {table_catalog=postgres, table_schema=public, table_name=customer_addresses, column_name=customer_id, constraint_catalog=postgres, constraint_schema=public, constraint_name=customer_addresses_customer_id_address_type_address_line_one_postal_code_key}
  + only in Cedar:    {table_catalog=postgres, table_schema=public, table_name=customer_addresses, column_name=postal_code, constraint_catalog=postgres, constraint_schema=public, constraint_name=customer_addresses_customer_id_address_type_address_line_one_postal_code_key}

[STATE_MISMATCH|infoSchemaKeyColumnUsage|MISSING_ROWS|]
infoSchemaKeyColumnUsage: 4 missing in Cedar, 0 extra in Cedar, 0 with different values
  - only in Postgres: {constraint_catalog=postgres, constraint_schema=public, constraint_name=customer_addresses_customer_id_address_type_address_line_on_key, table_catalog=postgres, table_schema=public, table_name=customer_addresses, column_name=address_line_one, ordinal_position=3}
  - only in Postgres: {constraint_catalog=postgres, constraint_schema=public, constraint_name=customer_addresses_customer_id_address_type_address_line_on_key, table_catalog=postgres, table_schema=public, table_name=customer_addresses, column_name=address_type, ordinal_position=2}
  - only in Postgres: {constraint_catalog=postgres, constraint_schema=public, constraint_name=customer_addresses_customer_id_address_type_address_line_on_key, table_catalog=postgres, table_schema=public, table_name=customer_addresses, column_name=customer_id, ordinal_position=1}
  - only in Postgres: {constraint_catalog=postgres, constraint_schema=public, constraint_name=customer_addresses_customer_id_address_type_address_line_on_key, table_catalog=postgres, table_schema=public, table_name=customer_addresses, column_name=postal_code, ordinal_position=4}

[STATE_MISMATCH|infoSchemaKeyColumnUsage|EXTRA_ROWS|]
infoSchemaKeyColumnUsage: 0 missing in Cedar, 4 extra in Cedar, 0 with different values
  + only in Cedar:    {constraint_catalog=postgres, constraint_schema=public, constraint_name=customer_addresses_customer_id_address_type_address_line_one_postal_code_key, table_catalog=postgres, table_schema=public, table_name=customer_addresses, column_name=address_line_one, ordinal_position=3}
  + only in Cedar:    {constraint_catalog=postgres, constraint_schema=public, constraint_name=customer_addresses_customer_id_address_type_address_line_one_postal_code_key, table_catalog=postgres, table_schema=public, table_name=customer_addresses, column_name=address_type, ordinal_position=2}
  + only in Cedar:    {constraint_catalog=postgres, constraint_schema=public, constraint_name=customer_addresses_customer_id_address_type_address_line_one_postal_code_key, table_catalog=postgres, table_schema=public, table_name=customer_addresses, column_name=customer_id, ordinal_position=1}
  + only in Cedar:    {constraint_catalog=postgres, constraint_schema=public, constraint_name=customer_addresses_customer_id_address_type_address_line_one_postal_code_key, table_catalog=postgres, table_schema=public, table_name=customer_addresses, column_name=postal_code, ordinal_position=4}

[STATE_MISMATCH|pg_attribute|MISSING_ROWS|]
pg_attribute: 4 missing in Cedar, 0 extra in Cedar, 0 with different values
  - only in Postgres: {nspname=public, relname=customer_addresses_customer_id_address_type_address_line_on_key, attnum=1, attnotnull=false, atthasdef=false, attidentity=, attgenerated=, attisdropped=false}
  - only in Postgres: {nspname=public, relname=customer_addresses_customer_id_address_type_address_line_on_key, attnum=2, attnotnull=false, atthasdef=false, attidentity=, attgenerated=, attisdropped=false}
  - only in Postgres: {nspname=public, relname=customer_addresses_customer_id_address_type_address_line_on_key, attnum=3, attnotnull=false, atthasdef=false, attidentity=, attgenerated=, attisdropped=false}
  - only in Postgres: {nspname=public, relname=customer_addresses_customer_id_address_type_address_line_on_key, attnum=4, attnotnull=false, atthasdef=false, attidentity=, attgenerated=, attisdropped=false}

[STATE_MISMATCH|pg_attribute|EXTRA_ROWS|]
pg_attribute: 0 missing in Cedar, 4 extra in Cedar, 0 with different values
  + only in Cedar:    {nspname=public, relname=customer_addresses_customer_id_address_type_address_line_one_postal_code_key, attnum=1, attnotnull=false, atthasdef=false, attidentity=, attgenerated=, attisdropped=false}
  + only in Cedar:    {nspname=public, relname=customer_addresses_customer_id_address_type_address_line_one_postal_code_key, attnum=2, attnotnull=false, atthasdef=false, attidentity=, attgenerated=, attisdropped=false}
  + only in Cedar:    {nspname=public, relname=customer_addresses_customer_id_address_type_address_line_one_postal_code_key, attnum=3, attnotnull=false, atthasdef=false, attidentity=, attgenerated=, attisdropped=false}
  + only in Cedar:    {nspname=public, relname=customer_addresses_customer_id_address_type_address_line_one_postal_code_key, attnum=4, attnotnull=false, atthasdef=false, attidentity=, attgenerated=, attisdropped=false}

[STATE_MISMATCH|pg_class|MISSING_ROWS|]
pg_class: 1 missing in Cedar, 0 extra in Cedar, 0 with different values
  - only in Postgres: {schema_name=public, relname=customer_addresses_customer_id_address_type_address_line_on_key, relkind=i, relnatts=4, relchecks=0, relreplident=n, relhasindex=false, relrowsecurity=false, relisshared=false, relpersistence=p, relhassubclass=false, relispopulated=true, relispartition=false}

[STATE_MISMATCH|pg_class|EXTRA_ROWS|]
pg_class: 0 missing in Cedar, 1 extra in Cedar, 0 with different values
  + only in Cedar:    {schema_name=public, relname=customer_addresses_customer_id_address_type_address_line_one_postal_code_key, relkind=i, relnatts=4, relchecks=0, relreplident=n, relhasindex=false, relrowsecurity=false, relisshared=false, relpersistence=p, relhassubclass=false, relispopulated=true, relispartition=false}

[STATE_MISMATCH|pg_constraint|MISSING_ROWS|]
pg_constraint: 1 missing in Cedar, 0 extra in Cedar, 0 with different values
  - only in Postgres: {schema_name=public, conname=customer_addresses_customer_id_address_type_address_line_on_key, contype=u, table_name=customer_addresses, condeferrable=false, condeferred=false, convalidated=true}

[STATE_MISMATCH|pg_constraint|EXTRA_ROWS|]
pg_constraint: 0 missing in Cedar, 1 extra in Cedar, 0 with different values
  + only in Cedar:    {schema_name=public, conname=customer_addresses_customer_id_address_type_address_line_one_postal_code_key, contype=u, table_name=customer_addresses, condeferrable=false, condeferred=false, convalidated=true}
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|getPGIndexes|MISSING_ROWS|`
- Bug id: `state_mismatch__getpgindexes__missing_rows__d36fbbf5`
- Hit by 32 generated migration(s)
- The reproducer also produces these signatures, very likely the same bug:
  - `STATE_MISMATCH|getPGIndexes|EXTRA_ROWS|` (`state_mismatch__getpgindexes__extra_rows__c2869108`, 32 migration(s))
  - `STATE_MISMATCH|infoSchemaConstraintColumnUsage|MISSING_ROWS|` (`state_mismatch__infoschemaconstraintcolumnusage__missing_rows__a6a8cd4a`, 344 migration(s))
  - `STATE_MISMATCH|infoSchemaConstraintColumnUsage|EXTRA_ROWS|` (`state_mismatch__infoschemaconstraintcolumnusage__extra_rows__8fa10b65`, 344 migration(s))
  - `STATE_MISMATCH|infoSchemaKeyColumnUsage|MISSING_ROWS|` (`state_mismatch__infoschemakeycolumnusage__missing_rows__c113e533`, 344 migration(s))
  - `STATE_MISMATCH|infoSchemaKeyColumnUsage|EXTRA_ROWS|` (`state_mismatch__infoschemakeycolumnusage__extra_rows__bb4f36c7`, 344 migration(s))
  - `STATE_MISMATCH|pg_attribute|MISSING_ROWS|` (`state_mismatch__pg_attribute__missing_rows__d6694ef7`, 32 migration(s))
  - `STATE_MISMATCH|pg_attribute|EXTRA_ROWS|` (`state_mismatch__pg_attribute__extra_rows__6fdb40e2`, 32 migration(s))
  - `STATE_MISMATCH|pg_class|MISSING_ROWS|` (`state_mismatch__pg_class__missing_rows__aaab647e`, 32 migration(s))
  - `STATE_MISMATCH|pg_class|EXTRA_ROWS|` (`state_mismatch__pg_class__extra_rows__d9b6ddc1`, 32 migration(s))
  - `STATE_MISMATCH|pg_constraint|MISSING_ROWS|` (`state_mismatch__pg_constraint__missing_rows__9aed55a0`, 344 migration(s))
  - `STATE_MISMATCH|pg_constraint|EXTRA_ROWS|` (`state_mismatch__pg_constraint__extra_rows__da6e4d5d`, 344 migration(s))
- Triage (llm): Both databases accept the UNIQUE constraint, and CedarDB supports unique constraints, so this is not a missing feature. The catalog exposes a generated index/constraint name that differs from PostgreSQL's: PostgreSQL truncates the auto-generated name to 63 bytes (NAMEDATALEN-1), while CedarDB keeps the full, longer name.

</details>

<!-- bug-signature: state_mismatch__getpgindexes__missing_rows__d36fbbf5 -->
<!-- bug-signature: state_mismatch__getpgindexes__extra_rows__c2869108 -->
<!-- bug-signature: state_mismatch__infoschemaconstraintcolumnusage__missing_rows__a6a8cd4a -->
<!-- bug-signature: state_mismatch__infoschemaconstraintcolumnusage__extra_rows__8fa10b65 -->
<!-- bug-signature: state_mismatch__infoschemakeycolumnusage__missing_rows__c113e533 -->
<!-- bug-signature: state_mismatch__infoschemakeycolumnusage__extra_rows__bb4f36c7 -->
<!-- bug-signature: state_mismatch__pg_attribute__missing_rows__d6694ef7 -->
<!-- bug-signature: state_mismatch__pg_attribute__extra_rows__6fdb40e2 -->
<!-- bug-signature: state_mismatch__pg_class__missing_rows__aaab647e -->
<!-- bug-signature: state_mismatch__pg_class__extra_rows__d9b6ddc1 -->
<!-- bug-signature: state_mismatch__pg_constraint__missing_rows__9aed55a0 -->
<!-- bug-signature: state_mismatch__pg_constraint__extra_rows__da6e4d5d -->
