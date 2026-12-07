# ALTER TABLE ADD COLUMN keeps 64-char column name; PostgreSQL truncates to 63 bytes

For a column name of 64 characters, PostgreSQL 16 truncates the name to 63 bytes and stores ...science_office, while CedarDB keeps the full ...science_officer name. This makes pg_attribute and information_schema.columns/column_udt_usage differ. CedarDB should apply PostgreSQL's identifier truncation to 63 bytes (or at least report it the same way).

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE TABLE employees ();
ALTER TABLE employees ADD COLUMN chief_stakeholder_engagement_management_planning_science_officer BOOLEAN;
ALTER TABLE employees ADD COLUMN chief_communication_management_planning_science_officer BOOLEAN;
```

## Catalog differences

`postgres` is the expected value, `cedar` the actual one.

```
[STATE_MISMATCH|infoSchemaColumnUdtUsage|EXTRA_ROWS|]
infoSchemaColumnUdtUsage: 0 missing in Cedar, 1 extra in Cedar, 0 with different values
  + only in Cedar:    {udt_catalog=postgres, udt_schema=pg_catalog, udt_name=bool, table_catalog=postgres, table_schema=public, table_name=employees, column_name=chief_stakeholder_engagement_management_planning_science_officer}

[STATE_MISMATCH|infoSchemaColumnUdtUsage|MISSING_ROWS|]
infoSchemaColumnUdtUsage: 1 missing in Cedar, 0 extra in Cedar, 0 with different values
  - only in Postgres: {udt_catalog=postgres, udt_schema=pg_catalog, udt_name=bool, table_catalog=postgres, table_schema=public, table_name=employees, column_name=chief_stakeholder_engagement_management_planning_science_office}

[STATE_MISMATCH|infoSchemaColumns|MISSING_ROWS|]
infoSchemaColumns: 1 missing in Cedar, 0 extra in Cedar, 0 with different values
  - only in Postgres: {table_catalog=postgres, table_schema=public, table_name=employees, column_name=chief_stakeholder_engagement_management_planning_science_office, ordinal_position=1, is_nullable=YES, character_maximum_length=null, numeric_precision_radix=null, numeric_scale=null, datetime_precision=null, interval_type=null, interval_precision=null, character_set_catalog=null, character_set_schema=null, character_set_name=null, domain_catalog=null, domain_schema=null, domain_name=null, udt_catalog=postgres, udt_schema=pg_catalog, udt_name=bool, scope_catalog=null, scope_schema=null, scope_name=null, maximum_cardinality=null, dtd_identifier=1, is_self_referencing=NO, is_identity=NO, is_generated=NEVER, generation_expression=null, is_updatable=YES}

[STATE_MISMATCH|infoSchemaColumns|EXTRA_ROWS|]
infoSchemaColumns: 0 missing in Cedar, 1 extra in Cedar, 0 with different values
  + only in Cedar:    {table_catalog=postgres, table_schema=public, table_name=employees, column_name=chief_stakeholder_engagement_management_planning_science_officer, ordinal_position=1, is_nullable=YES, character_maximum_length=null, numeric_precision_radix=null, numeric_scale=null, datetime_precision=null, interval_type=null, interval_precision=null, character_set_catalog=null, character_set_schema=null, character_set_name=null, domain_catalog=null, domain_schema=null, domain_name=null, udt_catalog=postgres, udt_schema=pg_catalog, udt_name=bool, scope_catalog=null, scope_schema=null, scope_name=null, maximum_cardinality=null, dtd_identifier=1, is_self_referencing=NO, is_identity=NO, is_generated=NEVER, generation_expression=null, is_updatable=YES}
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|infoSchemaColumnUdtUsage|EXTRA_ROWS|`
- Bug id: `state_mismatch__infoschemacolumnudtusage__extra_rows__891446fe`
- Hit by 2 generated migration(s)
- The reproducer also produces these signatures, very likely the same bug:
  - `STATE_MISMATCH|infoSchemaColumnUdtUsage|MISSING_ROWS|` (`state_mismatch__infoschemacolumnudtusage__missing_rows__5e9c3cd2`, 2 migration(s))
  - `STATE_MISMATCH|infoSchemaColumns|MISSING_ROWS|` (`state_mismatch__infoschemacolumns__missing_rows__fe419267`, 2 migration(s))
  - `STATE_MISMATCH|infoSchemaColumns|EXTRA_ROWS|` (`state_mismatch__infoschemacolumns__extra_rows__d51748d8`, 2 migration(s))
- Triage (llm): ADD COLUMN is supported, so this is not a missing feature. PostgreSQL truncates identifiers longer than 63 bytes (NAMEDATALEN-1), but CedarDB stores the full 64-character column name, which changes the catalog contents (pg_attribute, information_schema.columns, and the udt usage view). The mismatch is consistent with the one name difference: PostgreSQL stores ...science_office and CedarDB stores ...science_officer.

</details>

<!-- bug-signature: state_mismatch__infoschemacolumnudtusage__extra_rows__891446fe -->
<!-- bug-signature: state_mismatch__infoschemacolumnudtusage__missing_rows__5e9c3cd2 -->
<!-- bug-signature: state_mismatch__infoschemacolumns__missing_rows__fe419267 -->
<!-- bug-signature: state_mismatch__infoschemacolumns__extra_rows__d51748d8 -->
