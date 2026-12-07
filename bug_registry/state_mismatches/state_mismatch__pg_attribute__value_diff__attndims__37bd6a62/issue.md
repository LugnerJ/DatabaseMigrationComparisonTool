# Incorrect attndims value in pg_attribute for array columns

When creating a column with an array type (e.g., TEXT[]), CedarDB sets attndims to 0 in pg_attribute instead of the correct value (1), leading to a system catalog mismatch.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE TABLE products
(
    tags        TEXT[]
);
```

## Catalog difference

`postgres` is the expected value, `cedar` the actual one.

```
pg_attribute: 0 missing in Cedar, 0 extra in Cedar, 1 with different values
  ~ [attndims] in {nspname=public, relname=products, attname=tags, attnum=1, attcacheoff=-1, atttypmod=-1, attndims=1, attcompression=, attnotnull=false, atthasdef=false, attidentity=, attgenerated=, attisdropped=false, attislocal=true, attinhcount=0, attstattarget=-1, attacl=null, attfdwoptions=null}
      attndims: postgres=1, cedar=0
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|pg_attribute|VALUE_DIFF|attndims`
- Bug id: `state_mismatch__pg_attribute__value_diff__attndims__37bd6a62`
- Hit by 1 generated migration(s)
- Triage (llm): The system catalog 'pg_attribute' records array dimension information incorrectly for columns of array type, which deviates from PostgreSQL's expected metadata.

</details>

<!-- bug-signature: state_mismatch__pg_attribute__value_diff__attndims__37bd6a62 -->
