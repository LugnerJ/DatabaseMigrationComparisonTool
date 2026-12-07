# Column that is both PRIMARY KEY and FOREIGN KEY: the foreign key is missing and the primary key is reported as FOREIGN KEY

If a single column is declared as `PRIMARY KEY` and `REFERENCES` at the same time, CedarDB's catalog keeps only one constraint. In `information_schema.table_constraints` the foreign key `profiles_user_id_fkey` is missing, and the primary key `profiles_pkey` is listed with `constraint_type = 'FOREIGN KEY'`. PostgreSQL 16 lists both constraints with their correct types. `information_schema.constraint_table_usage` is affected the same way.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE SCHEMA IF NOT EXISTS app;

CREATE TABLE app.users (
    id SERIAL PRIMARY KEY
);

CREATE TABLE app.profiles (
    user_id INTEGER PRIMARY KEY REFERENCES app.users(id) ON DELETE CASCADE
);
```

```sql
SELECT constraint_name, table_name, constraint_type
FROM information_schema.table_constraints
WHERE constraint_schema = 'app' AND table_name = 'profiles';
```

| | `profiles_pkey` | `profiles_user_id_fkey` |
| --- | --- | --- |
| PostgreSQL 16 | `PRIMARY KEY` | `FOREIGN KEY` |
| CedarDB | `FOREIGN KEY` | missing |

## Catalog differences

`postgres` is the expected value, `cedar` the actual one.

```
[STATE_MISMATCH|infoSchemaTableConstraints|MISSING_ROWS|]
  - only in Postgres: {constraint_schema=app, constraint_name=profiles_user_id_fkey, table_schema=app, table_name=profiles, constraint_type=FOREIGN KEY, is_deferrable=NO, initially_deferred=NO}
[STATE_MISMATCH|infoSchemaTableConstraints|EXTRA_ROWS|]
  + only in Cedar:    {constraint_schema=app, constraint_name=profiles_pkey, table_schema=app, table_name=profiles, constraint_type=FOREIGN KEY, is_deferrable=NO, initially_deferred=NO}
[STATE_MISMATCH|infoSchemaConstraintTableUsage|MISSING_ROWS|]
  - only in Postgres: {table_schema=app, table_name=users, constraint_schema=app, constraint_name=profiles_user_id_fkey}
[STATE_MISMATCH|infoSchemaConstraintTableUsage|EXTRA_ROWS|]
  + only in Cedar:    {table_schema=app, table_name=users, constraint_schema=app, constraint_name=profiles_pkey}
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Reduced from `V20260625_122431__.sql` (18 -> 3 statements), verified and reproduced in fresh containers
- Signatures:
  - `STATE_MISMATCH|infoSchemaTableConstraints|MISSING_ROWS|` (`state_mismatch__infoschematableconstraints__missing_rows__895aa49f`)
  - `STATE_MISMATCH|infoSchemaTableConstraints|EXTRA_ROWS|` (`state_mismatch__infoschematableconstraints__extra_rows__c853d826`)
  - `STATE_MISMATCH|infoSchemaConstraintTableUsage|MISSING_ROWS|` (`state_mismatch__infoschemaconstrainttableusage__missing_rows__f2f5601c`)
  - `STATE_MISMATCH|infoSchemaConstraintTableUsage|EXTRA_ROWS|` (`state_mismatch__infoschemaconstrainttableusage__extra_rows__f8aa6f1d`)
- These generic signatures are also produced by #7 (auto-generated constraint names not truncated to 63 bytes), so the hit counts in the registry mix both bugs. The tool first attached this reproducer to #7; it is a separate cause: the reproducer has no name longer than 63 bytes.

</details>

<!-- bug-signature: state_mismatch__infoschematableconstraints__missing_rows__895aa49f -->
<!-- bug-signature: state_mismatch__infoschematableconstraints__extra_rows__c853d826 -->
<!-- bug-signature: state_mismatch__infoschemaconstrainttableusage__missing_rows__f2f5601c -->
<!-- bug-signature: state_mismatch__infoschemaconstrainttableusage__extra_rows__f8aa6f1d -->
