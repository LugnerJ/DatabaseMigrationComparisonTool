# Incorrect atttypmod value in pg_attribute for view column in sales.monthly_sales

The atttypmod for the total_sales column in the monthly_sales view returns an unexpected non-zero value instead of the standard -1, suggesting a metadata tracking error.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE SCHEMA sales;
CREATE TABLE sales.orders (
    order_total numeric(10,2),
    order_date date
);
CREATE VIEW sales.monthly_sales AS
    SELECT date_trunc('month', order_date) AS month, SUM(order_total) AS total_sales
    FROM sales.orders
    GROUP BY month;
```

## Catalog difference

`postgres` is the expected value, `cedar` the actual one.

```
pg_attribute: 0 missing in Cedar, 0 extra in Cedar, 1 with different values
  ~ [atttypmod] in {nspname=sales, relname=monthly_sales, attname=total_sales, attnum=2, attcacheoff=-1, atttypmod=-1, attndims=0, attcompression=, attnotnull=false, atthasdef=false, attidentity=, attgenerated=, attisdropped=false, attislocal=true, attinhcount=0, attstattarget=-1, attacl=null, attfdwoptions=null}
      atttypmod: postgres=-1, cedar=1179654
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|pg_attribute|VALUE_DIFF|atttypmod`
- Bug id: `state_mismatch__pg_attribute__value_diff__atttypmod__98cc8d12`
- Hit by 137 generated migration(s)
- Triage (llm): A system catalog column (atttypmod) reports a non-standard value for a view column, indicating an internal representation error rather than a missing feature.

</details>

<!-- bug-signature: state_mismatch__pg_attribute__value_diff__atttypmod__98cc8d12 -->
