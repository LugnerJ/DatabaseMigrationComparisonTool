# information_schema.element_types reports VARCHAR(100)[] element type as text, not varchar

For CREATE TABLE tasks (tags VARCHAR(100)[]), information_schema.element_types shows data_type=text and udt_name=text for the array element, while PostgreSQL shows character varying and varchar. The element type should match the declared VARCHAR type. The length is NULL in both databases, so only the type name differs.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE TABLE tasks (
    tags VARCHAR(100)[]
);
```

## Catalog differences

`postgres` is the expected value, `cedar` the actual one.

```
[STATE_MISMATCH|InfoSchemaElementTypes|VALUE_DIFF|data_type]
InfoSchemaElementTypes: 0 missing in Cedar, 0 extra in Cedar, 1 with different values
  ~ [data_type, udt_name] in {object_catalog=postgres, object_schema=public, object_name=tasks, object_type=TABLE, collection_type_identifier=1, data_type=character varying, character_maximum_length=null, character_octet_length=null, character_set_catalog=null, character_set_schema=null, character_set_name=null, collation_catalog=null, collation_schema=null, collation_name=null, numeric_precision_radix=null, datetime_precision=null, interval_type=null, interval_precision=null, udt_catalog=postgres, udt_schema=pg_catalog, udt_name=varchar, scope_catalog=null, scope_schema=null, scope_name=null, maximum_cardinality=null, dtd_identifier=a1}
      data_type: postgres=character varying, cedar=text
      udt_name: postgres=varchar, cedar=text

[STATE_MISMATCH|InfoSchemaElementTypes|VALUE_DIFF|udt_name]
InfoSchemaElementTypes: 0 missing in Cedar, 0 extra in Cedar, 1 with different values
  ~ [data_type, udt_name] in {object_catalog=postgres, object_schema=public, object_name=tasks, object_type=TABLE, collection_type_identifier=1, data_type=character varying, character_maximum_length=null, character_octet_length=null, character_set_catalog=null, character_set_schema=null, character_set_name=null, collation_catalog=null, collation_schema=null, collation_name=null, numeric_precision_radix=null, datetime_precision=null, interval_type=null, interval_precision=null, udt_catalog=postgres, udt_schema=pg_catalog, udt_name=varchar, scope_catalog=null, scope_schema=null, scope_name=null, maximum_cardinality=null, dtd_identifier=a1}
      data_type: postgres=character varying, cedar=text
      udt_name: postgres=varchar, cedar=text
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|InfoSchemaElementTypes|VALUE_DIFF|data_type`
- Bug id: `state_mismatch__infoschemaelementtypes__value_diff__data_type__0e47de6e`
- Hit by 37 generated migration(s)
- The reproducer also produces these signatures, very likely the same bug:
  - `STATE_MISMATCH|InfoSchemaElementTypes|VALUE_DIFF|udt_name` (`state_mismatch__infoschemaelementtypes__value_diff__udt_name__56124e84`, 37 migration(s))
- Triage (llm): CedarDB supports both arrays and VARCHAR, so this is not a missing feature. It reports the element type of a VARCHAR(100)[] column as text rather than character varying / varchar, which is wrong catalog content for a type that was created.

</details>

<!-- bug-signature: state_mismatch__infoschemaelementtypes__value_diff__data_type__0e47de6e -->
<!-- bug-signature: state_mismatch__infoschemaelementtypes__value_diff__udt_name__56124e84 -->
