# ALTER COLUMN SET DATA TYPE rejects INTEGER to SMALLINT that PostgreSQL accepts

On a table with a single INTEGER column, `ALTER TABLE employees ALTER COLUMN performance_score SET DATA TYPE SMALLINT;` fails with SQLSTATE 42846 'column "performance_score" cannot be cast automatically to type smallint'. PostgreSQL 16 runs it successfully because an assignment cast from integer to smallint exists, and ALTER COLUMN TYPE permits assignment casts when no USING clause is given. CedarDB should allow this conversion, or at least accept assignment casts the way PostgreSQL does.

CedarDB fails on this script, PostgreSQL 16 runs every statement successfully.

## Reproducer

```sql
CREATE TABLE employees (
    performance_score INTEGER
);
ALTER TABLE employees ALTER COLUMN performance_score SET DATA TYPE SMALLINT;
```

## Error (CedarDB)

```
[42846] ERROR: column "performance_score" cannot be cast automatically to type smallint

Failing statement (statement 2 of 2):
ALTER TABLE employees ALTER COLUMN performance_score SET DATA TYPE SMALLINT
```

PostgreSQL 16: all 2 statements succeed.

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `CEDAR_FAILURE|42846|ALTER TABLE ALTER COLUMN TYPE|column "?" cannot be cast automatically to type smallint`
- Bug id: `cedar_failure__42846__alter_table_alter_column_type__column_cannot_be_cast_automatically_to_t__cd85f309`
- Hit by 1 generated migration(s)
- Triage (llm): ALTER COLUMN ... SET DATA TYPE is a supported feature, and PostgreSQL accepts an integer-to-smallint change without a USING clause because an assignment cast exists. CedarDB rejects it with a generic 'cannot be cast automatically' error rather than a 'not supported' message, so this is a rejection of a valid statement, not a deliberate limitation.

</details>

<!-- bug-signature: cedar_failure__42846__alter_table_alter_column_type__column_cannot_be_cast_automatically_to_t__cd85f309 -->
