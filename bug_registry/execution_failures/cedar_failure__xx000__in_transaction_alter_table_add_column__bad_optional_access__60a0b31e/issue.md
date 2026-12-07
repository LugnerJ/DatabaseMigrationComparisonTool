# ALTER TABLE ADD COLUMN fails on CedarDB: bad optional access [inside a rolled back transaction] (+1 related)

CedarDB fails on this script, PostgreSQL 16 runs every statement successfully.

## Reproducer

Run inside one transaction that is rolled back:

```sql
BEGIN;
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY
);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ROLLBACK;
```

## Error (CedarDB)

```
[XX000] ERROR: bad optional access
  Detail: The error occurred during: ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);

Failing statement (statement 2 of 2):
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id)
```

PostgreSQL 16: all 2 statements succeed.

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-12-02, compiled on 2026-12-02, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- The whole script runs in one transaction (`BEGIN` ... `ROLLBACK`) on a fresh database; afterwards the database must be exactly as before.

<details><summary>Detection details</summary>

- Signature: `CEDAR_FAILURE|XX000|IN TRANSACTION: ALTER TABLE ADD COLUMN|bad optional access`
- Bug id: `cedar_failure__xx000__in_transaction_alter_table_add_column__bad_optional_access__60a0b31e`
- Hit by 470 generated migration(s)
- The reproducer also produces these signatures, very likely the same bug:
  - `CEDAR_FAILURE|XX000|ALTER TABLE ADD COLUMN|bad optional access` (`cedar_failure__xx000__alter_table_add_column__bad_optional_access__c5c6ba1f`, 478 migration(s))
- Triage (rule): SQLSTATE XX000 (internal error)

</details>

<!-- bug-signature: cedar_failure__xx000__in_transaction_alter_table_add_column__bad_optional_access__60a0b31e -->
<!-- bug-signature: cedar_failure__xx000__alter_table_add_column__bad_optional_access__c5c6ba1f -->
