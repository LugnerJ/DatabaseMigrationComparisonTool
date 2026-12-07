# ALTER TABLE ADD COLUMN wrongly rejected when a view depends on the table

ALTER TABLE products ADD COLUMN x BOOLEAN fails with 2BP01 'cannot add column ... because other objects depend on it' when a view v (SELECT * FROM products) exists, while PostgreSQL 16 succeeds. Adding a column does not break an existing view, so this dependency check should not trigger for ADD COLUMN.

CedarDB fails on this script, PostgreSQL 16 runs every statement successfully.

## Reproducer

```sql
CREATE TABLE products();
CREATE VIEW v AS SELECT * FROM products;
ALTER TABLE products ADD COLUMN x BOOLEAN;
```

## Error (CedarDB)

```
[2BP01] ERROR: cannot add column to table "products" because other objects depend on it
  Detail: v depends on it
The error occurred during: ALTER TABLE products ADD COLUMN x BOOLEAN;
  Hinweis: Use DROP ... CASCADE to drop the dependent objects too.

Failing statement (statement 3 of 3):
ALTER TABLE products ADD COLUMN x BOOLEAN
```

PostgreSQL 16: all 3 statements succeed.

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `CEDAR_FAILURE|2BP01|ALTER TABLE ADD COLUMN|cannot add column to table "?" because other objects depend on it`
- Bug id: `cedar_failure__2bp01__alter_table_add_column__cannot_add_column_to_table_because_other__cf0c4fbb`
- Hit by 21 generated migration(s)
- Triage (llm): CedarDB supports CREATE VIEW and ALTER TABLE ADD COLUMN, and PostgreSQL 16 allows adding a column to a table that a view depends on since the view's SELECT * is expanded at creation time and adding a column does not invalidate it. CedarDB wrongly blocks the statement with a dependency error that should not trigger.

</details>

<!-- bug-signature: cedar_failure__2bp01__alter_table_add_column__cannot_add_column_to_table_because_other__cf0c4fbb -->
