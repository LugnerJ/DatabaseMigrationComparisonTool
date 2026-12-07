# information_schema.columns query fails for table with INTERVAL column

After CREATE TABLE products (average_lead_time INTERVAL) succeeds, querying information_schema.columns fails with 'invalid number format for integer: no digits found in "INTERVAL"'. PostgreSQL returns the column metadata normally. The catalog code appears to parse the INTERVAL type name as a number.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE TABLE products (
    average_lead_time INTERVAL
);
```

## Catalog difference

`postgres` is the expected value, `cedar` the actual one.

```
infoSchemaColumns: query failed in cedar: ERROR: invalid number format for integer: no digits found in "INTERVAL"
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|infoSchemaColumns|QUERY_FAILED|cedar: invalid number format for integer: no digits found in "?"`
- Bug id: `state_mismatch__infoschemacolumns__query_failed__cedar_invalid_number_format_for_integer__0787d0d2`
- Hit by 30 generated migration(s)
- Triage (llm): CedarDB accepts CREATE TABLE with an INTERVAL column, so it supports the type, but its information_schema.columns query then fails with an internal integer-parsing error on the type name. That is an internal error for a supported feature, not a deliberate rejection.

</details>

<!-- bug-signature: state_mismatch__infoschemacolumns__query_failed__cedar_invalid_number_format_for_integer__0787d0d2 -->
