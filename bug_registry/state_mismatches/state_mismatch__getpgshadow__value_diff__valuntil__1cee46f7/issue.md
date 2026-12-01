# CREATE ROLE ... VALID UNTIL is accepted but rolvaliduntil is NULL in the catalog

A role created with VALID UNTIL 'infinity' shows NULL in pg_authid.rolvaliduntil, pg_roles.rolvaliduntil and pg_shadow.valuntil, while PostgreSQL 16 reports 292278994-08-17 00:00:00. The clause is accepted but its value is not persisted or exposed. Reproducer: CREATE ROLE app_write_role WITH NOLOGIN; CREATE ROLE hr_manager_user WITH LOGIN PASSWORD '...' IN ROLE app_write_role VALID UNTIL 'infinity'; then query the catalog for hr_manager_user.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE ROLE app_write_role WITH NOLOGIN;
CREATE ROLE hr_manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_write_role VALID UNTIL 'infinity';
```

## Catalog differences

`postgres` is the expected value, `cedar` the actual one.

```
[STATE_MISMATCH|getPgShadow|VALUE_DIFF|valuntil]
getPgShadow: 0 missing in Cedar, 0 extra in Cedar, 1 with different values
  ~ [valuntil] in {usename=hr_manager_user, usecreatedb=false, usesuper=false, userepl=false, usebypassrls=false, valuntil=292278994-08-17 00:00:00.0, useconfig=null}
      valuntil: postgres=292278994-08-17 00:00:00.0, cedar=null

[STATE_MISMATCH|getRoles|VALUE_DIFF|rolvaliduntil]
getRoles: 0 missing in Cedar, 0 extra in Cedar, 1 with different values
  ~ [rolvaliduntil] in {rolname=hr_manager_user, rolsuper=false, rolinherit=true, rolcreaterole=false, rolcreatedb=false, rolcanlogin=true, rolreplication=false, rolpassword=********, rolvaliduntil=292278994-08-17 00:00:00.0, rolbypassrls=false, rolconfig=null}
      rolvaliduntil: postgres=292278994-08-17 00:00:00.0, cedar=null

[STATE_MISMATCH|pg_Authid|VALUE_DIFF|rolvaliduntil]
pg_Authid: 0 missing in Cedar, 0 extra in Cedar, 1 with different values
  ~ [rolvaliduntil] in {rolname=hr_manager_user, rolsuper=false, rolinherit=true, rolcreaterole=false, rolcreatedb=false, rolcanlogin=true, rolreplication=false, rolbypassrls=false, rolvaliduntil=292278994-08-17 00:00:00.0}
      rolvaliduntil: postgres=292278994-08-17 00:00:00.0, cedar=null
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|getPgShadow|VALUE_DIFF|valuntil`
- Bug id: `state_mismatch__getpgshadow__value_diff__valuntil__1cee46f7`
- Hit by 5 generated migration(s)
- The reproducer also produces these signatures, very likely the same bug:
  - `STATE_MISMATCH|getRoles|VALUE_DIFF|rolvaliduntil` (`state_mismatch__getroles__value_diff__rolvaliduntil__58a2e938`, 5 migration(s))
  - `STATE_MISMATCH|pg_Authid|VALUE_DIFF|rolvaliduntil` (`state_mismatch__pg_authid__value_diff__rolvaliduntil__52217954`, 5 migration(s))
- Triage (llm): CREATE ROLE ... VALID UNTIL is supported syntax and CedarDB runs it without error, but it stores nothing: rolvaliduntil, pg_authid.rolvaliduntil and pg_shadow.valuntil all come back NULL where the role was created with 'infinity'. This is wrong catalog content for a feature CedarDB accepts, not a rejected feature.

</details>

<!-- bug-signature: state_mismatch__getpgshadow__value_diff__valuntil__1cee46f7 -->
<!-- bug-signature: state_mismatch__getroles__value_diff__rolvaliduntil__58a2e938 -->
<!-- bug-signature: state_mismatch__pg_authid__value_diff__rolvaliduntil__52217954 -->
