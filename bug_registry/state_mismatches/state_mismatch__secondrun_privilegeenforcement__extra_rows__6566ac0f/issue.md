# Privilege catalog lists extra 'denied' row for billing_service on audit_logs with no grants

After CREATE USER billing_service and CREATE TABLE audit_logs, with no GRANT issued, CedarDB's privilege-enforcement catalog shows a row for billing_service on public.audit_logs with select/insert/update/delete all 'denied'. PostgreSQL shows no such row. The extra entry is spurious catalog state for a role that was never granted anything.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

Run this script twice in a row (autocommit), the difference shows up in the second run:

```sql
DROP TABLE IF EXISTS audit_logs;
CREATE TABLE audit_logs (
    action_type VARCHAR(50),
    changed_by VARCHAR(100)
);
CREATE USER billing_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
ALTER TABLE audit_logs ALTER COLUMN changed_by SET NOT NULL;
```

## Catalog difference

`postgres` is the expected value, `cedar` the actual one.

```
secondRun:privilegeEnforcement: 0 missing in Cedar, 1 extra in Cedar, 0 with different values
  + only in Cedar:    {role_name=billing_service, table_schema=public, table_name=audit_logs, select=denied, insert=denied, update=denied, delete=denied}
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-12-02, compiled on 2026-12-02, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- The script runs twice in a row in autocommit mode on a fresh database; the difference shows up in the second run.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|secondRun:privilegeEnforcement|EXTRA_ROWS|`
- Bug id: `state_mismatch__secondrun_privilegeenforcement__extra_rows__6566ac0f`
- Hit by 1 generated migration(s)
- Triage (llm): CedarDB supports roles and privileges, yet its privilege-enforcement catalog reports an extra row for billing_service on audit_logs with explicit 'denied' flags, though no grant was ever made. PostgreSQL reports no such row, so this is catalog content that does not match what was created.

</details>

<!-- bug-signature: state_mismatch__secondrun_privilegeenforcement__extra_rows__6566ac0f -->
