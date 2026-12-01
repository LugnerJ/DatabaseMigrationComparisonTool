# DROP FUNCTION IF EXISTS errors with 'schema does not exist' instead of skipping

DROP FUNCTION IF EXISTS app_core.fn_order_total(bigint) fails with 'schema "app_core" does not exist' when the schema is absent, while PostgreSQL 16 succeeds with a NOTICE. IF EXISTS should make the statement a no-op for any missing function or schema.

CedarDB fails on this script, PostgreSQL 16 runs every statement successfully.

## Reproducer

```sql
DROP FUNCTION IF EXISTS app_core.fn_order_total(bigint);
```

## Error (CedarDB)

```
[3F000] ERROR: schema "app_core" does not exist
  Detail: at: DROP FUNCTION IF EXISTS app_core.fn_order_total(bigint) *error* 
  Hinweis: Verify object names, schemas and the search_path. Docs: https://cedardb.com/docs/references/objects/

Failing statement (statement 1 of 1):
DROP FUNCTION IF EXISTS app_core.fn_order_total(bigint)
```

PostgreSQL 16: all 1 statement succeeds.

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `CEDAR_FAILURE|3F000|DROP FUNCTION|schema "?" does not exist`
- Bug id: `cedar_failure__3f000__drop_function__schema_does_not_exist__bde49421`
- Hit by 7 generated migration(s)
- Triage (llm): DROP FUNCTION IF EXISTS is defined to succeed when the target does not exist, and PostgreSQL 16 emits only a NOTICE when the schema is missing. CedarDB raises a 3F000 error, so this is an error for a statement that must succeed by its own definition, not a deliberately unsupported feature.

</details>

<!-- bug-signature: cedar_failure__3f000__drop_function__schema_does_not_exist__bde49421 -->
