# information_schema marks simple single-table view as not updatable or insertable

For `CREATE VIEW employee_public_info AS SELECT * FROM t;` over a single table, information_schema.columns.is_updatable and information_schema.views/tables.is_insertable_into report NO in CedarDB, but PostgreSQL reports YES. If CedarDB does not support DML through views, the catalog should still reflect the view's actual updatability as PostgreSQL defines it, or the limitation should be documented.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE TABLE t(a INT);
CREATE VIEW employee_public_info AS SELECT*FROM t;
```

## Catalog differences

`postgres` is the expected value, `cedar` the actual one.

```
[STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|is_updatable]
infoSchemaColumns: 0 missing in Cedar, 0 extra in Cedar, 1 with different values
  ~ [is_updatable] in {table_catalog=postgres, table_schema=public, table_name=employee_public_info, column_name=a, ordinal_position=1, is_nullable=YES, character_maximum_length=null, numeric_precision_radix=2, numeric_scale=0, datetime_precision=null, interval_type=null, interval_precision=null, character_set_catalog=null, character_set_schema=null, character_set_name=null, domain_catalog=null, domain_schema=null, domain_name=null, udt_catalog=postgres, udt_schema=pg_catalog, udt_name=int4, scope_catalog=null, scope_schema=null, scope_name=null, maximum_cardinality=null, dtd_identifier=1, is_self_referencing=NO, is_identity=NO, is_generated=NEVER, generation_expression=null, is_updatable=YES}
      is_updatable: postgres=YES, cedar=NO

[STATE_MISMATCH|infoSchema|VALUE_DIFF|is_insertable_into]
infoSchema: 0 missing in Cedar, 0 extra in Cedar, 1 with different values
  ~ [is_insertable_into] in {table_catalog=postgres, table_schema=public, table_name=employee_public_info, table_type=VIEW, self_referencing_column_name=null, reference_generation=null, user_defined_type_catalog=null, user_defined_type_schema=null, user_defined_type_name=null, is_insertable_into=YES, is_typed=NO, commit_action=null}
      is_insertable_into: postgres=YES, cedar=NO
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|is_updatable`
- Bug id: `state_mismatch__infoschemacolumns__value_diff__is_updatable__3cf512df`
- Hit by 10 generated migration(s)
- The reproducer also produces these signatures, very likely the same bug:
  - `STATE_MISMATCH|infoSchema|VALUE_DIFF|is_insertable_into` (`state_mismatch__infoschema__value_diff__is_insertable_into__76be4107`, 12 migration(s))
- Triage (llm): A simple single-table view is auto-updatable in PostgreSQL, so is_updatable and is_insertable_into should be YES. CedarDB returns NO, a concrete wrong value rather than a NULL or empty placeholder, so this is not just an untracked catalog column.

</details>

<!-- bug-signature: state_mismatch__infoschemacolumns__value_diff__is_updatable__3cf512df -->
<!-- bug-signature: state_mismatch__infoschema__value_diff__is_insertable_into__76be4107 -->
