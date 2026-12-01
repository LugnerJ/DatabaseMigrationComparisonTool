# information_schema.columns reports numeric_scale 6 for unconstrained NUMERIC columns

For a column declared as plain NUMERIC (no precision or scale), information_schema.columns returns numeric_scale = 6, including for the view columns derived from SUM and AVG over it. PostgreSQL returns NULL because no scale was specified, so CedarDB should report NULL here.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE TABLE t(a NUMERIC);
CREATE VIEW v AS SELECT SUM(a),AVG(a)FROM t;
```

## Catalog difference

`postgres` is the expected value, `cedar` the actual one.

```
infoSchemaColumns: 0 missing in Cedar, 0 extra in Cedar, 3 with different values
  ~ [numeric_scale] in {table_catalog=postgres, table_schema=public, table_name=t, column_name=a, ordinal_position=1, is_nullable=YES, character_maximum_length=null, numeric_precision_radix=10, numeric_scale=null, datetime_precision=null, interval_type=null, interval_precision=null, character_set_catalog=null, character_set_schema=null, character_set_name=null, domain_catalog=null, domain_schema=null, domain_name=null, udt_catalog=postgres, udt_schema=pg_catalog, udt_name=numeric, scope_catalog=null, scope_schema=null, scope_name=null, maximum_cardinality=null, dtd_identifier=1, is_self_referencing=NO, is_identity=NO, is_generated=NEVER, generation_expression=null, is_updatable=YES}
      numeric_scale: postgres=null, cedar=6
  ~ [numeric_scale] in {table_catalog=postgres, table_schema=public, table_name=v, column_name=sum, ordinal_position=1, is_nullable=YES, character_maximum_length=null, numeric_precision_radix=10, numeric_scale=null, datetime_precision=null, interval_type=null, interval_precision=null, character_set_catalog=null, character_set_schema=null, character_set_name=null, domain_catalog=null, domain_schema=null, domain_name=null, udt_catalog=postgres, udt_schema=pg_catalog, udt_name=numeric, scope_catalog=null, scope_schema=null, scope_name=null, maximum_cardinality=null, dtd_identifier=1, is_self_referencing=NO, is_identity=NO, is_generated=NEVER, generation_expression=null, is_updatable=NO}
      numeric_scale: postgres=null, cedar=6
  ~ [numeric_scale] in {table_catalog=postgres, table_schema=public, table_name=v, column_name=avg, ordinal_position=2, is_nullable=YES, character_maximum_length=null, numeric_precision_radix=10, numeric_scale=null, datetime_precision=null, interval_type=null, interval_precision=null, character_set_catalog=null, character_set_schema=null, character_set_name=null, domain_catalog=null, domain_schema=null, domain_name=null, udt_catalog=postgres, udt_schema=pg_catalog, udt_name=numeric, scope_catalog=null, scope_schema=null, scope_name=null, maximum_cardinality=null, dtd_identifier=2, is_self_referencing=NO, is_identity=NO, is_generated=NEVER, generation_expression=null, is_updatable=NO}
      numeric_scale: postgres=null, cedar=6
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|numeric_scale`
- Bug id: `state_mismatch__infoschemacolumns__value_diff__numeric_scale__8ec933aa`
- Hit by 111 generated migration(s)
- Triage (llm): NUMERIC is a supported type, and PostgreSQL reports numeric_scale as NULL for an unconstrained NUMERIC column. CedarDB reports a made-up scale of 6 for both the table column and the view columns, which is wrong catalog content rather than an unimplemented feature.

</details>

<!-- bug-signature: state_mismatch__infoschemacolumns__value_diff__numeric_scale__8ec933aa -->
