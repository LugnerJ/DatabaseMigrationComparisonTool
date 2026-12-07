# timestamptz minus interval '100 days' ignores DST and is shifted by one hour

Subtracting `interval '100 days'` from CURRENT_TIMESTAMP in a session with a DST-observing time zone (e.g. Europe/Berlin) stores a value one hour later than PostgreSQL does (e.g. 19:48+02 instead of 18:48+02 for a date across the CEST/CET change). Day-based intervals should be applied as calendar days in the session time zone, as PostgreSQL does.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE TABLE db_organizations (
    org_id bigint,
    legal_name varchar(255),
    trade_name varchar(255),
    tax_identifier varchar(50),
    registration_number varchar(100),
    headquarters_address text,
    billing_email varchar(255),
    is_tax_exempt boolean,
    annual_revenue_currency varchar(3),
    established_on date,
    created_at timestamp with time zone,
    updated_at timestamp with time zone
);
INSERT INTO db_organizations (org_id, legal_name, trade_name, tax_identifier, registration_number, headquarters_address, billing_email, is_tax_exempt, annual_revenue_currency, established_on, created_at, updated_at)
VALUES
(101, 'Global Conglomerate Industries Inc.', 'Global Dynamics', 'US-998877665-A', 'REG-10928374', '100 Innovation Way, Suite 400, Tech City, CA 94016', 'finance@globaldynamics.io', false, 'USD', '2010-05-15', CURRENT_TIMESTAMP - interval '100 days', CURRENT_TIMESTAMP - interval '100 days'),
(102, 'Sovereign Logistics Group Ltd.', 'Sovereign Shipping', 'UK-GB123456789', 'REG-88273619', 'Warehouse 12, Portside Road, Southampton, UK', 'billing@sovereignlogistics.co.uk', false, 'GBP', '2015-09-01', CURRENT_TIMESTAMP - interval '80 days', CURRENT_TIMESTAMP - interval '80 days');
```

## Catalog difference

`postgres` is the expected value, `cedar` the actual one.

```
tableData: 0 missing in Cedar, 0 extra in Cedar, 4 with different values
  ~ [timestamptz] in {table_schema=public, table_name=db_organizations, row_key=(101,Global Conglomerate Industries Inc.,Global Dynamics,US-998877665-A,REG-10928374,100 Innovation Way, Suite 400, Tech City, CA 94016,finance@globaldynamics.io,f,USD,2010-05-15), column_name=created_at, timestamptz=2026-08-29 18:48:37.303451+02}
      timestamptz: postgres=2026-08-29 18:48:37.303451+02, cedar=2026-08-29 19:48:37.366497+02
  ~ [timestamptz] in {table_schema=public, table_name=db_organizations, row_key=(101,Global Conglomerate Industries Inc.,Global Dynamics,US-998877665-A,REG-10928374,100 Innovation Way, Suite 400, Tech City, CA 94016,finance@globaldynamics.io,f,USD,2010-05-15), column_name=updated_at, timestamptz=2026-08-29 18:48:37.303451+02}
      timestamptz: postgres=2026-08-29 18:48:37.303451+02, cedar=2026-08-29 19:48:37.366497+02
  ~ [timestamptz] in {table_schema=public, table_name=db_organizations, row_key=(102,Sovereign Logistics Group Ltd.,Sovereign Shipping,UK-GB123456789,REG-88273619,Warehouse 12, Portside Road, Southampton, UK,billing@sovereignlogistics.co.uk,f,GBP,2015-09-01), column_name=created_at, timestamptz=2026-09-18 18:48:37.303451+02}
      timestamptz: postgres=2026-09-18 18:48:37.303451+02, cedar=2026-09-18 19:48:37.366497+02
  ~ [timestamptz] in {table_schema=public, table_name=db_organizations, row_key=(102,Sovereign Logistics Group Ltd.,Sovereign Shipping,UK-GB123456789,REG-88273619,Warehouse 12, Portside Road, Southampton, UK,billing@sovereignlogistics.co.uk,f,GBP,2015-09-01), column_name=updated_at, timestamptz=2026-09-18 18:48:37.303451+02}
      timestamptz: postgres=2026-09-18 18:48:37.303451+02, cedar=2026-09-18 19:48:37.366497+02
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-12-02, compiled on 2026-12-02, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|tableData|VALUE_DIFF|timestamptz`
- Bug id: `state_mismatch__tabledata__value_diff__timestamptz__8c23153e`
- Hit by 14 generated migration(s)
- Triage (llm): CedarDB supports timestamptz arithmetic, and the stored values are wrong: `CURRENT_TIMESTAMP - interval '100 days'` lands exactly one hour later than PostgreSQL's result. The likely cause is that CedarDB subtracts 100 days as 2400 absolute hours and ignores the DST change between August (CEST) and December (CET), while PostgreSQL subtracts calendar days in the session time zone.

</details>

<!-- bug-signature: state_mismatch__tabledata__value_diff__timestamptz__8c23153e -->
