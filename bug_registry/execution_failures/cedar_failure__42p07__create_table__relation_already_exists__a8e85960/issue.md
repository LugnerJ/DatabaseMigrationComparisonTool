# CREATE TABLE fails with 'relation already exists' for duplicate FK constraint names across tables

Creating a second table with a foreign key constraint named fk_project fails with 42P07 'relation "fk_project" already exists', because CedarDB appears to register the constraint name as a global relation name. PostgreSQL 16 accepts the same statement, since constraint names only need to be unique per table. The first table's constraint name should not block constraint creation on an unrelated table.

CedarDB fails on this script, PostgreSQL 16 runs every statement successfully.

## Reproducer

```sql
CREATE TABLE a(i INT PRIMARY KEY);
CREATE TABLE b(j INT,CONSTRAINT fk_project FOREIGN KEY(j)REFERENCES a(i));
CREATE TABLE c(j INT,CONSTRAINT fk_project FOREIGN KEY(j)REFERENCES a(i));
```

## Error (CedarDB)

```
[42P07] ERROR: relation "fk_project" already exists
  Detail: The error occurred during: CREATE TABLE c(j INT,CONSTRAINT fk_project FOREIGN KEY(j)REFERENCES a(i));
  Hinweis: An object with the same name already exists. Use IF NOT EXISTS, or drop the existing object. Docs: https://cedardb.com/docs/references/objects/

Failing statement (statement 3 of 3):
CREATE TABLE c(j INT,CONSTRAINT fk_project FOREIGN KEY(j)REFERENCES a(i))
```

PostgreSQL 16: all 3 statements succeed.

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `CEDAR_FAILURE|42P07|CREATE TABLE|relation "?" already exists`
- Bug id: `cedar_failure__42p07__create_table__relation_already_exists__a8e85960`
- Hit by 4 generated migration(s)
- Triage (llm): PostgreSQL scopes foreign key constraint names to their table, so two tables may share one, and the statement succeeds. CedarDB treats the constraint name as a relation name and rejects the second table with a name clash that PostgreSQL does not have.

</details>

<!-- bug-signature: cedar_failure__42p07__create_table__relation_already_exists__a8e85960 -->
