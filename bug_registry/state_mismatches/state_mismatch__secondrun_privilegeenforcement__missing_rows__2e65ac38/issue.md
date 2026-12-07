# Table privileges granted to a role are missing from catalog after GRANT INSERT

After CREATE SCHEMA, CREATE TABLE, and GRANT INSERT ON corp.audit_log TO app_admin, PostgreSQL reports a privilege-enforcement row for app_admin on corp.audit_log, but CedarDB reports no row for that role and table. CedarDB should expose or track the table privileges it accepts through GRANT.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

Run this script twice in a row (autocommit), the difference shows up in the second run:

```sql
DROP SCHEMA IF EXISTS corp CASCADE;
CREATE SCHEMA corp;
CREATE TABLE corp.audit_log (
    audit_id SERIAL,
    table_name VARCHAR(100) NOT NULL
);
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_auditor LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
-- Section 6: Schema level grants
GRANT USAGE ON SCHEMA corp TO app_admin, app_writer, app_readonly, app_auditor;
GRANT INSERT ON corp.audit_log TO app_admin;
```

## Catalog difference

`postgres` is the expected value, `cedar` the actual one.

```
secondRun:privilegeEnforcement: 1 missing in Cedar, 0 extra in Cedar, 0 with different values
  - only in Postgres: {role_name=app_admin, table_schema=corp, table_name=audit_log, select=denied, insert=denied, update=denied, delete=denied}
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-12-02, compiled on 2026-12-02, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- The script runs twice in a row in autocommit mode on a fresh database; the difference shows up in the second run.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|secondRun:privilegeEnforcement|MISSING_ROWS|`
- Bug id: `state_mismatch__secondrun_privilegeenforcement__missing_rows__2e65ac38`
- Hit by 1 generated migration(s)
- Triage (llm): GRANT is a feature CedarDB supports and accepts without error, yet the privilege probe returns no row at all for app_admin on corp.audit_log, while PostgreSQL returns one. Missing privilege state for a granted table is a wrong result, not a documented restriction. The probe's all-'denied' values in PostgreSQL look odd, so the exact expected values are not fully clear.

</details>

<!-- bug-signature: state_mismatch__secondrun_privilegeenforcement__missing_rows__2e65ac38 -->
