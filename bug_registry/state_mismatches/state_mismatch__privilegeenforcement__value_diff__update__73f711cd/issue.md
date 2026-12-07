# UPDATE privilege granted to role reported as denied in privilege catalog

After `GRANT INSERT, UPDATE ON ingestion.jobs TO ingestion_service`, the privilege catalog shows INSERT as allowed but UPDATE as denied for that role. PostgreSQL shows both as allowed, so the UPDATE grant is either not recorded or not reflected in the catalog view.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE ROLE ingestion_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA ingestion;
CREATE TABLE ingestion.jobs (
    scheduled_at TIMESTAMPTZ,
    status TEXT CHECK (status IN ('pending','running','failed','completed'))
);
GRANT USAGE ON SCHEMA ingestion TO ingestion_service;
GRANT INSERT, UPDATE ON ingestion.jobs TO ingestion_service;
```

## Catalog difference

`postgres` is the expected value, `cedar` the actual one.

```
privilegeEnforcement: 0 missing in Cedar, 0 extra in Cedar, 1 with different values
  ~ [update] in {role_name=ingestion_service, table_schema=ingestion, table_name=jobs, select=denied, insert=allowed, update=allowed, delete=denied}
      update: postgres=allowed, cedar=denied
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-12-02, compiled on 2026-12-02, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|privilegeEnforcement|VALUE_DIFF|update`
- Bug id: `state_mismatch__privilegeenforcement__value_diff__update__73f711cd`
- Hit by 4 generated migration(s)
- Triage (llm): The reproducer runs `GRANT INSERT, UPDATE ON ingestion.jobs TO ingestion_service`, and PostgreSQL reports UPDATE as allowed. CedarDB reports it as denied, even though INSERT in the same grant is reported correctly. GRANT is a supported feature, so this is wrong catalog content, not a known limitation.

</details>

<!-- bug-signature: state_mismatch__privilegeenforcement__value_diff__update__73f711cd -->
