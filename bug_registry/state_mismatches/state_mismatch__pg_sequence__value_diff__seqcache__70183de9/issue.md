# pg_sequence.seqcache value mismatch for sequences with custom cache

When creating a sequence with a custom cache value, the `seqcache` column in `pg_sequence` incorrectly defaults to 1 in CedarDB instead of storing the specified cache size.

Both PostgreSQL 16 and CedarDB run this script successfully, but the system catalog differs afterwards.

## Reproducer

```sql
CREATE SEQUENCE roles_id_seq AS integer START WITH 1 INCREMENT BY 1 MINVALUE 1 CACHE 10;
```

## Catalog difference

`postgres` is the expected value, `cedar` the actual one.

```
pg_Sequence: 0 missing in Cedar, 0 extra in Cedar, 1 with different values
  ~ [seqcache] in {schema_name=public, sequence_name=roles_id_seq, seqstart=1, seqincrement=1, seqmax=2147483647, seqmin=1, seqcache=10, seqcycle=false}
      seqcache: postgres=10, cedar=1
```

## Environment

- CedarDB: `PostgreSQL 16.3 compatible CedarDB v2026-11-18, compiled on 2026-11-18, arm64 build`
- PostgreSQL: `postgres:16-alpine`
- Each statement runs in autocommit mode on a fresh database.

<details><summary>Detection details</summary>

- Signature: `STATE_MISMATCH|pg_Sequence|VALUE_DIFF|seqcache`
- Bug id: `state_mismatch__pg_sequence__value_diff__seqcache__70183de9`
- Hit by 2 generated migration(s)
- Triage (llm): The system catalog fails to reflect the user-defined sequence cache size, indicating a discrepancy between the requested configuration and the internal state.

</details>

<!-- bug-signature: state_mismatch__pg_sequence__value_diff__seqcache__70183de9 -->
