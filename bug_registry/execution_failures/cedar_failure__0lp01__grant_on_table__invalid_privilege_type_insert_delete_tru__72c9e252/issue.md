# GRANT ALL on a sequence fails with table-only privilege list instead of USAGE, SELECT, UPDATE

`GRANT ALL ON s TO u` where `s` is a sequence fails with SQLSTATE 0LP01 'invalid privilege type INSERT, DELETE, TRUNCATE, REFERENCES, TRIGGER'. PostgreSQL 16 accepts it and grants the sequence-applicable privileges (USAGE, SELECT, UPDATE). CedarDB should expand ALL according to the object type, not the table privilege set.

CedarDB fails on this script, PostgreSQL 16 runs every statement successfully.

## Reproducer

```sql
CREATE ROLE u;
CREATE SEQUENCE s;
GRANT ALL ON s TO u;
```

## Error (CedarDB)

```
[0LP01] ERROR: invalid privilege type INSERT, DELETE, TRUNCATE, REFERENCES, TRIGGER
  Detail: at: GRANT ALL *error*  ON s TO u

Failing statement (statement 3 of 3):
GRANT ALL ON s TO u
```

PostgreSQL 16: all 3 statements succeed.

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `CEDAR_FAILURE|0LP01|GRANT ON TABLE|invalid privilege type INSERT, DELETE, TRUNCATE, REFERENCES, TRIGGER`
- Bug id: `cedar_failure__0lp01__grant_on_table__invalid_privilege_type_insert_delete_tru__72c9e252`
- Hit by 2 generated migration(s)
- Triage (llm): CedarDB supports GRANT on sequences, but it expands GRANT ALL to the table privilege set (INSERT, DELETE, TRUNCATE, REFERENCES, TRIGGER) and rejects it. PostgreSQL expands ALL for a sequence to USAGE, SELECT, UPDATE and runs the statement successfully.

</details>

<!-- bug-signature: cedar_failure__0lp01__grant_on_table__invalid_privilege_type_insert_delete_tru__72c9e252 -->
