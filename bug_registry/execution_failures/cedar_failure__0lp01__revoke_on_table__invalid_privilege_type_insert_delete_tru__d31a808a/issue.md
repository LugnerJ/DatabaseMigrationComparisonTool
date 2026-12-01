# REVOKE ALL PRIVILEGES on a sequence fails with table-only privilege list

REVOKE ALL PRIVILEGES ON <sequence> FROM <role> fails with 'invalid privilege type INSERT, DELETE, TRUNCATE, REFERENCES, TRIGGER', which are table-only privileges. PostgreSQL 16 accepts the statement, and ALL should expand to the sequence privileges (USAGE, SELECT, UPDATE) for sequence objects.

CedarDB fails on this script, PostgreSQL 16 runs every statement successfully.

## Reproducer

```sql
CREATE ROLE app_reader;
CREATE TABLE t1 (id BIGSERIAL);
CREATE TABLE t2 (id BIGSERIAL);
REVOKE ALL PRIVILEGES ON t1_id_seq, t2_id_seq FROM app_reader;
```

## Error (CedarDB)

```
[0LP01] ERROR: invalid privilege type INSERT, DELETE, TRUNCATE, REFERENCES, TRIGGER
  Detail: at: REVOKE ALL PRIVILEGES *error*  ON t1_id_seq, t2_id_seq FROM app_reader

Failing statement (statement 4 of 4):
REVOKE ALL PRIVILEGES ON t1_id_seq, t2_id_seq FROM app_reader
```

PostgreSQL 16: all 4 statements succeed.

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `CEDAR_FAILURE|0LP01|REVOKE ON TABLE|invalid privilege type INSERT, DELETE, TRUNCATE, REFERENCES, TRIGGER`
- Bug id: `cedar_failure__0lp01__revoke_on_table__invalid_privilege_type_insert_delete_tru__d31a808a`
- Hit by 1 generated migration(s)
- Triage (llm): CedarDB supports sequences (BIGSERIAL) and REVOKE, and PostgreSQL 16 accepts REVOKE ALL PRIVILEGES on sequences. CedarDB instead expands ALL to the table privilege list and rejects it, so this is a wrong error for a supported statement, not a deliberate restriction.

</details>

<!-- bug-signature: cedar_failure__0lp01__revoke_on_table__invalid_privilege_type_insert_delete_tru__d31a808a -->
