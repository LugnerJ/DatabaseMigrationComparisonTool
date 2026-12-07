# ALTER TABLE RENAME COLUMN fails when a view depends on the column (PostgreSQL allows it)

Renaming a table column that a view selects from fails with SQLSTATE 2BP01 'cannot rename column because other objects depend on it'. PostgreSQL 16 performs the rename without error because views reference columns by attnum, so renames do not break them. CedarDB should allow the rename and keep the view intact, and should only block operations that would actually invalidate a dependent object.

CedarDB fails on this script, PostgreSQL 16 runs every statement successfully.

## Reproducer

```sql
CREATE TABLE employees (
    dept_id INTEGER
);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
CREATE VIEW engineering_staff AS SELECT * FROM employees WHERE dept_id = 1;
ALTER TABLE employees RENAME COLUMN middle_name TO middle_initial;
```

## Error (CedarDB)

```
[2BP01] ERROR: cannot rename column "middle_name" because other objects depend on it
  Detail: engineering_staff depends on it
The error occurred during: ALTER TABLE employees RENAME COLUMN middle_name TO middle_initial;
  Hinweis: Use DROP ... CASCADE to drop the dependent objects too.

Failing statement (statement 4 of 4):
ALTER TABLE employees RENAME COLUMN middle_name TO middle_initial
```

PostgreSQL 16: all 4 statements succeed.

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `CEDAR_FAILURE|2BP01|ALTER TABLE RENAME COLUMN|cannot rename column "?" because other objects depend on it`
- Bug id: `cedar_failure__2bp01__alter_table_rename_column__cannot_rename_column_because_other_objec__ef5bff78`
- Hit by 1 generated migration(s)
- Triage (llm): PostgreSQL allows renaming a column that a view references, because views bind to columns by attribute number, so the rename succeeds. CedarDB supports both ALTER TABLE RENAME COLUMN and views, so this dependency check is wrongly triggered rather than a deliberately unsupported feature.

</details>

<!-- bug-signature: cedar_failure__2bp01__alter_table_rename_column__cannot_rename_column_because_other_objec__ef5bff78 -->
