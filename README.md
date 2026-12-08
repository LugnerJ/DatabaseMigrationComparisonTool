# IDP-Jonas

IDP-Jonas is a Spring Boot/Maven test harness for evaluating PostgreSQL migrations against CedarDB. It can generate migration SQL with a language model (by default through the local Claude Code CLI, alternatively through OpenRouter), validate the SQL on PostgreSQL 16, and compare the resulting database state in PostgreSQL and CedarDB.

The project has two related workflows:

1. Generate PostgreSQL migration scripts with an LLM and save the scripts that pass PostgreSQL execution.
2. Execute migration scripts against PostgreSQL and CedarDB, then compare their catalog-state changes to identify compatibility problems.

## What is implemented

### Migration generation

`MigrationSqlGenerationService`:

- sends a migration request to the configured `LlmClient`: `llm.provider: claude-code` (default) runs the locally installed `claude` CLI with the model `claude-code.model`, `llm.provider: openrouter` calls the OpenRouter chat-completions endpoint with `openrouter.model`;
- requests complex PostgreSQL 16 SQL containing tables, users, permissions, and long expressions;
- executes the SQL in a temporary `postgres:16-alpine` Testcontainers database;
- retries invalid SQL up to three times, asking the model to correct the PostgreSQL error;
- writes successful migrations as timestamped `VyyyyMMdd_HHmmss__.sql` files (`VyyyyMMdd_HHmmss_N__.sql` if that name is taken);
- records per-model totals, failures, first/second/third-attempt successes, and average successful attempts in `migration_stats_*.json`.

The application runner calls the generator `migration.generation-runs` times (300) whenever the Spring Boot application starts. With `migration.concurrency` greater than 1 (default 8), `ConcurrentMigrationGenerator` runs that many generations at the same time; with 1 they run one after another. The threads share one atomic counter of remaining runs, so exactly `generation-runs` generations happen in total. If a run throws (e.g. the LLM's usage limit), no new runs start, the running ones finish and the error is rethrown. Concurrent runs that finish in the same second get unique file names (`V…_2__.sql`, `_3`, ...), and updates to the stats files are synchronized.

### PostgreSQL/CedarDB compatibility tests

`MigrationCompatibilityTest` starts isolated containers for:

- PostgreSQL 16 Alpine;
- CedarDB from the private image `cedardb/cedardb`.

For each migration, the test captures selected PostgreSQL system-catalog and `information_schema` results, the rows of the user tables and the results of some probes (see below) before and after execution. It calculates the delta for each query and asserts that CedarDB produces the same delta as PostgreSQL.

Each migration runs in up to four phases, each compared on its own (`Detection`):

1. **Rollback** (`-Dcompare.rollback=false` turns it off): the whole migration inside `BEGIN ... ROLLBACK`. Afterwards both databases must be exactly as before, and Cedar must accept every statement inside the transaction that PostgreSQL accepts. Migration tools like Flyway and Liquibase run each migration in a transaction. Migrations with their own transaction control (`BEGIN`, `COMMIT`, `SAVEPOINT`, ...) or with statements that can't run in a transaction block (`CREATE/DROP DATABASE`, `VACUUM`, `... CONCURRENTLY`, `CALL`, `DO`, ...) skip this phase; if PostgreSQL still refuses a statement in a transaction (SQLSTATE 25001), only the state is compared. If Cedar is not back in its old state, the other phases don't run, they would start on a dirty database.
2. **Migration**: every statement in autocommit mode, as `psql` does.
3. **Restart** (`-Dcompare.restart=false` turns it off): if the migration showed no difference, Cedar is shut down cleanly (`docker stop`, SIGTERM) and started again with its data. Its whole state (catalog, table data, probes) must then be exactly as before the restart, as it is in PostgreSQL, so this phase compares Cedar with itself; the full state is compared, not a delta, so lost rows and objects show up as `MISSING_ROWS`. A Cedar that doesn't stop within 60 seconds or stops with an exit code other than 0 is a crash `no clean shutdown`, one that doesn't come back a crash as well. Docker gives the restarted container a new host port; the connections are pointed at it. If the state changed, the second run is skipped.
4. **Second run** (`-Dcompare.secondRun=false` turns it off): if the first run showed no difference, the same migration once more. Both must fail at the same statement (e.g. `already exists`) or both succeed (e.g. with `IF NOT EXISTS`) and change the state in the same way.

Postgres and Cedar run each phase and each snapshot at the same time.

**Table data and probes** (`DataSnapshot`):

- `tableData`: every cell of every user table (at most 1000 rows per table, `-Dcompare.maxRowsPerTable`; a larger table is compared by its row count), keyed by schema, table, primary key and column. Floats are compared by value, JSON by content. The value is stored under the name of its type, so a different value gives a signature like `tableData / VALUE_DIFF / [numeric]`. Times of `now()` and random UUIDs differ between the databases by nature: times (`timestamp`, `timestamptz`, `time`, `timetz`) at most 15 minutes apart and two non-null UUIDs count as the same, and such columns are not part of the row key.
- `constraintEnforcement`: for every table with rows, in a transaction that is rolled back, one of its rows is inserted again (`duplicate_row`, a primary key or unique constraint must reject it) and copies with NULL in one column (`null_value`). All values are copied, also of identity columns (`OVERRIDING SYSTEM VALUE`), so no sequence advances. A NULL that only Cedar rejects is no difference (Cedar may guarantee NOT NULL where PostgreSQL can't).
- `privilegeEnforcement`: for every role that is no superuser and every user table and view, `SET ROLE`, a real `SELECT count(*)`, and an `INSERT`, `UPDATE` and `DELETE` that touch no row (`WHERE false`): `allowed`, `denied` or `unclear` (another error, e.g. Cedar checks NOT NULL before the privilege; no difference). The `SELECT` has to read: Cedar checks no privilege for a query that reads nothing. Only with `MY_LICENSE_KEY` (CedarDB Community Edition neither grants nor checks privileges); `-Dcompare.privileges=true|false` decides explicitly.

`-Dcompare.data=false` and `-Dcompare.probes=false` turn these off.

**Every test gets fresh containers.** Each test starts its own pair of containers and stops it afterwards, so nothing an earlier migration left behind (e.g. Cedar's memory) can affect it. For faster runs, `-Dcontainers.reuse=25` lets a test thread keep its pair for 25 tests. Between two tests, `DatabaseResetter` brings both databases back to their clean state and verifies that with a full snapshot (catalog and data); the verified state is the "before" state of the next migration. A pair whose reset fails, whose database died, or whose test crashed Cedar or broke off with an error is replaced. A Cedar crash on reused containers counts only if the migration crashes Cedar on freshly started containers too. The snapshots use a small connection pool per database; every migration run gets a new connection of its own, so what it does to its session (`SET ROLE`, `SET search_path`, an open transaction) never reaches the snapshots or the next migration.

The tests also check database stability after execution, including invalid indexes, broken public views, and hanging `idle in transaction` sessions. There is also a sequential-migration test that executes the migration corpus without restarting the databases and compares the final accumulated state. A smaller set of migrations is tested in fresh, separately created containers as well.

### Migration corpus and classifications

All migrations are in `src/test/resources/migrations`, and the test never moves them. The result of the last run per migration is stored in `results/outcomes.json` (sorted by file name, so a run only changes the lines of the migrations it ran):

```json
"V20261112_145445__.sql" : {
  "outcome" : "BUG",
  "signatures" : [ "cedar_failure__3f000__drop_function__schema_does_not_exist__bde49421" ],
  "detail" : "Cedar: Statement 3 of 85 failed [3F000]: ERROR: schema \"app_core\" does not exist",
  "cedarVersion" : "...",
  "testedAt" : "2026-11-24T..."
}
```

| Outcome | Meaning | Test result |
| --- | --- | --- |
| `SUCCESS` | Both databases behave the same and Cedar passes the stability checks. | passed |
| `BUG` | A divergence that is not a known limitation; `signatures` are its bug registry ids (empty for a failed stability check). | failed |
| `KNOWN_LIMITATION` | Cedar rejects a feature it does not support (yet): a "not implemented" error, a `KnownLimitations` rule (see below) or a bug whose stored triage says so. | skipped |
| `LICENSE_MISSING` | Cedar needs `MY_LICENSE_KEY` for a statement. | skipped |
| `BOTH_FAIL` | Both databases fail; the migration itself is invalid. | skipped |
| `ERROR` | The test itself failed (timeout, lost connection, ...). | error |

A migration without an entry is untested. `-Dmigrations.select` chooses which migrations the delta test and the sequential test run, as a comma separated list: `untested` (default), `all`, `failed` (`BUG` and `ERROR`) or outcome names such as `bug`, `limitations`, `success`, `both_fail`. For example, after a new Cedar release, `-Dmigrations.select=limitations` checks whether known limitations are gone, and `-Dmigrations.select=bug` whether bugs were fixed. `-Dmigrations.dir` and `-Dmigrations.outcomes` change the locations.

`SystemCatalogQuery` defines the state queries used by the comparison. Queries can be enabled or disabled individually where PostgreSQL and CedarDB expose different representations or where the result is not currently comparable.

`pg_attribute` compares every column that is not an id, except the physical storage of Cedar's own engine (`attlen`, `attbyval`, `attalign`, `attstorage`), `attoptions` (PostgreSQL's internal `pg_attver` entry) and PostgreSQL's fast default (`atthasmissing`, `attmissingval`). Cedar may guarantee NOT NULL where PostgreSQL can't (e.g. for the columns of `CREATE TABLE ... AS SELECT`): in `pg_attribute.attnotnull` and `information_schema.columns.is_nullable`, NOT NULL only in Cedar is no difference, NOT NULL only in PostgreSQL still is (`SystemCatalogQuery.stricterInCedarFor`).

The other queries select every column that both databases have and that is comparable. Left out on purpose, because they say nothing about the migration or differ by design:

| Left out | Reason |
| --- | --- |
| ids (`oid`, `regclass`, `regproc`, ... columns, `information_schema.*.specific_name`) | differ per database; objects are identified by schema and name instead |
| `relpages`, `reltuples`, `relallvisible`, `procost`, `prorows`, `proparallel` | statistics and planner estimates |
| `relhasrules`, `relhastriggers`, `pg_tables.hastriggers` | PostgreSQL implements views with rules and foreign keys with internal triggers |
| `attlen`, `attbyval`, `attalign`, `attstorage`, `typlen`, `typbyval`, `typalign`, `typstorage` | physical storage of Cedar's own engine |
| `conbin`, `adbin`, `indexprs`, `indpred`, `proargdefaults`, `prosqlbody`, `typdefaultbin`, `relpartbound` | internal node trees |
| `pg_views.definition`, `information_schema.views.view_definition`, `information_schema.columns.column_default`, `information_schema.check_constraints` | Cedar formats expressions differently; the views are compared by the tables and columns they use (`view_table_usage`, `view_column_usage`), defaults and CHECK expressions normalized (see below) |
| `connoinherit` | Cedar has no table inheritance and reports every CHECK as NO INHERIT |
| `information_schema.columns.character_octet_length` | storage limit of `text` (1 GB in PostgreSQL, 2 GB in Cedar) |
| array types and row types of views in `pg_type` | PostgreSQL creates them for every table and view, Cedar doesn't |

Privileges (`relacl`, `attacl`, `proacl`, `typacl`, `nspacl`) are compared as sorted entries like `app_reader=U/postgres`: Cedar writes the same entries, sometimes in another order. `typacl` is left out for the row type of a table, to which Cedar copies the table's privileges. Password hashes (`rolpassword`, `pg_shadow.passwd`) are left out, they contain a random salt.

`pg_indexes.indexdef` is compared without the schema `public.` in front of the table and without double quotes: Cedar leaves out both (e.g. `timestamp` instead of `"timestamp"`).

DEFAULT expressions (`pg_get_expr` of `pg_attrdef`) and CHECK constraints (`pg_get_constraintdef`) are compared after `ExpressionNormalizer`: without casts, parentheses, double quotes and the qualifiers `pg_catalog.` and `public.`, in lower case, with `~~` as `LIKE`, `= ANY (ARRAY[...])` as `IN`, `BETWEEN` as two comparisons and `CURRENT_TIMESTAMP` as `now()`. PostgreSQL prints `'abc'::character varying` and `CHECK (((a > (0)::numeric)))`, Cedar `'abc'::varchar` and `CHECK (a > 0)`. The normalization is lossy on purpose: every formatting difference has to go, a different literal, column, operator or function remains.

Also compared: comments with the object they belong to (`pg_description`, `pg_shdescription`), role memberships (`pg_auth_members`), default privileges (`pg_default_acl`), databases (`pg_database`: owner, `datallowconn`, `datconnlimit`, `datistemplate`, sorted `datacl`), settings of `ALTER DATABASE/ROLE ... SET` (`pg_db_role_setting`) and the current value of every sequence (`pg_sequences.last_value`).

### Bug signatures and the bug registry

Every divergence between PostgreSQL and CedarDB is reduced to a `BugSignature` that decides what counts as "the same bug":

| Kind | Signature |
| --- | --- |
| `CEDAR_FAILURE` (Cedar fails, Postgres succeeds) | SQLSTATE + first line of the error with quoted names, literals and numbers replaced by `?` + statement type (`CREATE INDEX`, `ALTER TABLE ADD COLUMN`, ...) |
| `POSTGRES_ONLY_FAILURE` (Postgres fails, Cedar succeeds) | same fields, taken from the PostgreSQL error |
| `STATE_MISMATCH` (both succeed, catalog delta differs) | system table + diff kind (`MISSING_ROWS`, `EXTRA_ROWS`, `VALUE_DIFF`, `QUERY_FAILED`) + for value diffs one differing column, e.g. `pg_attribute / VALUE_DIFF / [attnotnull]`; for `QUERY_FAILED` the database and the normalized error, e.g. `infoSchemaColumns / QUERY_FAILED / [cedar: invalid number format for integer: no digits found in "?"]` |

**Phases.** A divergence in the rollback phase, the restart or the second run gets the phase in its signature: the statement type of a failure or crash starts with `IN TRANSACTION: `, `AFTER RESTART: ` or `SECOND RUN: `, the table of a state mismatch with `rollback:`, `restart:` or `secondRun:` (e.g. `CEDAR_FAILURE|XX000|IN TRANSACTION: CREATE INDEX|...`, `rollback:pg_class / EXTRA_ROWS`, `restart:pg_class / MISSING_ROWS`). The reproducer, the oracle and the issue run the reproducer in that phase; the issue and the triage prompt say how (inside `BEGIN ... ROLLBACK`, with a restart of Cedar afterwards, or twice in a row). The progress line of each migration lists the phases that ran.

**Crashes.** After the migration, and again after the catalog snapshot, both databases must still be alive: the container runs and answers `SELECT 1` within 20 seconds. If Cedar is not, the only signature is a `CEDAR_CRASH`: how it died (`container stopped` or `server does not respond`) + the type of the statement it died at (or `after the migration`). The exit code (with "killed because it ran out of memory" if Docker's OOM killer stopped it) and the last 30 lines of the container log are kept as evidence, without the lines that name the license holder or show the license key. A crash is always triaged as `BUG` without the LLM, and its issue gets the labels `cedar-crash` and `critical`. A Cedar that only closes the connection but stays alive is an ordinary `CEDAR_FAILURE`; a dead PostgreSQL is a problem of the test setup (`ERROR`). Every Cedar container has a memory limit of 2 GB without swap (`-Dcedar.memory=3g` changes it): Cedar sizes its buffers by it, and a Cedar that needs more is killed on its own instead of the shared Docker memory running out and the OOM killer hitting a container of another test. If a database can't even be reached when the migration starts, the result is an `ERROR` that says how it died (e.g. `container stopped, exit code 137, killed because it ran out of memory`). The Cedar connections have a socket timeout of 3 minutes, longer than the statement timeout, so a hanging server ends as `server does not respond` instead of blocking the test.

A Cedar error saying a feature is not implemented (`... not implemented yet`, `... not yet implemented`, `... has not been implemented`) is a known gap, not a bug: it gets no signature, is not registered or reduced, the outcome is `KNOWN_LIMITATION`, and the test is skipped instead of failing.

`DatabaseState.diff()` reports every differing system table. A catalog query that fails in only one database (for example Cedar's `information_schema.columns` as soon as a table has an `INTERVAL` column) does not abort the snapshot: the error is kept instead of the rows and reported as `QUERY_FAILED`, so the migration is registered as a bug instead of ending as a test error. A query that fails in both databases is not compared. Rows are compared as multisets; a PostgreSQL row and a CedarDB row with the same key columns (`SystemCatalogQuery` key columns) are reported as a `VALUE_DIFF` instead of one missing and one extra row. One system table can therefore yield several signatures: one for missing rows, one for extra rows and one per differing column. A column that differs in many rows, or together with other columns, is still one signature, so every type of mismatch gets exactly one reproducer.

Each signature gets one folder, separated by category:

```
bug_registry/
  execution_failures/<signature-id>/   CEDAR_FAILURE, POSTGRES_ONLY_FAILURE
  state_mismatches/<signature-id>/     STATE_MISMATCH
```

Each folder holds `meta.json` (signature, hit counter, all migrations that hit it, error or the diff rows of exactly this mismatch from the first hit) and `original.sql` (the first migration that hit it). `Files.createDirectory` is the claim, so only the first migration with a new signature is stored, even with parallel tests; later hits only add to the counter. The compatibility test registers every divergence automatically. To (re)fill the registry from migrations that diverged before, rerun them, e.g. with `-Dmigrations.select=bug,limitations`.

`-DbugRegistry.dir=...` changes the registry location.

### Minimal reproducers (oracle + mechanical reduction)

`Reducer` shrinks the `original.sql` of a registered bug to `reproducer.sql` without an LLM. The `ReproducerOracle` answers one question per candidate: does it still produce the target signature, and does it still run cleanly on PostgreSQL? For `POSTGRES_ONLY_FAILURE`, only the last statement may fail. Steps:

1. Run the original twice; if the outcomes differ it is marked `FLAKY` and not reduced.
2. Drop everything after the statement where the bug appears. For state mismatches this is the shortest prefix that still shows the mismatch, found by binary search.
3. Remove halves, then quarters, and so on, of the remaining statements (delta debugging). The bug statement is kept.
4. Inside statements, remove CREATE TABLE columns and constraints, column clauses (`NOT NULL`, `DEFAULT`, `REFERENCES`, ...) and ALTER TABLE actions.

Steps 3 and 4 repeat until nothing more can be removed, and the result is verified on two more runs. Every candidate starts on a clean database: `DatabaseResetter` drops everything a migration can add (including new databases, with `DROP DATABASE ... WITH (FORCE)`), then checks the reset by comparing a full catalog snapshot with the snapshot taken on the fresh container; a new database that is still there counts as a difference. If the snapshots differ, it resets the settings of `ALTER DATABASE/ROLE ... SET`, recreates `public` (restoring the baseline's comment on it, which Cedar does not have) and checks again. If they still differ, for example because Cedar cannot run `DROP OWNED BY` and a role with privileges on `public` stays behind, the container is replaced by a freshly started one, which becomes the new baseline; a candidate is never judged on a dirty database. Hard resets and restarts are counted under `reduction` in `meta.json`. The final check in fresh containers has no restart and fails instead. The outcome (status, statement counts, oracle runs, log) is stored under `reduction` in `meta.json`.

**Automatic reduction.** When the compatibility test registers a *new* signature, it reduces that bug right away on the same containers, after the test's own checks. The baseline for the reset is taken before the migration runs. A failed reduction is logged and stored in `meta.json`, but does not change the test's result. Turn it off with `-DbugRegistry.autoReduce=false`. Add `-DbugRegistry.llm=true` to include the LLM loop.

To reduce registered bugs by hand, for example after an automatic run timed out or was turned off:

```shell
mvn test -Dtest='MigrationCompatibilityTest#reduceRegisteredBug' -DbugRegistry.reduce=true
```

Only bugs without `reproducer.sql` are reduced. `-DbugRegistry.only=<part of the signature id>` restricts the run, and `-DbugRegistry.reduceAll=true` redoes existing reproducers.

**LLM reduction loop (opt-in, `-DbugRegistry.llm=true`).** Once steps 3 and 4 stop shrinking the reproducer, `LlmCandidateProposer` asks the generator's `LlmClient` (provider and model from `application.yaml`, overridable with e.g. `-Dllm.provider=openrouter -Dopenrouter.model=...`; the OpenRouter key can also come from `OPENROUTER_API_KEY`) for a smaller migration. The LLM gets up to 20 tries (`-DbugRegistry.llmCalls=20`). Every try is checked: the answer has to be smaller SQL (fewer characters) than the smallest reproducer found so far, and the oracle has to confirm it still reproduces the bug. A valid answer is shrunk mechanically again and becomes the new smallest reproducer; the next try starts from it. After all tries the smallest reproducer is picked. Already tested candidates are answered from the cache, and a time limit per bug (`-DbugRegistry.timeLimit=60m`) stops the loop early. The rejected attempts and their reasons go back into the next prompt.

**Final check.** A reproducer that was verified twice is run once more in newly started containers. Only then is it written as `reproducer.sql` and `meta.json` gets `"status": "DONE"`. Other outcomes are `FLAKY`, `NOT_REPRODUCED`, `NOT_VERIFIED` and `FRESH_CHECK_FAILED`; for the last two the candidate is kept as `reproducer.unverified.sql`. Newly registered bugs have the status `REGISTERED`.

**LLM refinement of large reproducers.** The mechanical steps cannot shrink inside an expression, so a bug in a long `INSERT ... WITH ...` or a long `GRANT` list can leave a reproducer of a few statements but over a thousand characters. A second pass runs the LLM loop only on those, starting from the existing `reproducer.sql` instead of the original migration:

```shell
with-secrets mvn test -Dtest='MigrationCompatibilityTest#refineReproducerWithLlm' -DbugRegistry.refine=true -Dllm.provider=openrouter
```

It picks bugs whose `reproducer.sql` has at least 300 characters of SQL (`-DbugRegistry.refineMinLength=300`) and that were not refined before (`-DbugRegistry.refineAgain=true` includes them); `-DbugRegistry.only`, `-DbugRegistry.llmCalls` and `-DbugRegistry.timeLimit` work as above. `reproducer.sql` is only replaced if the result is smaller and passes the two verification runs and the final check in fresh containers; otherwise it stays untouched. The status stays `DONE`, and the outcome (`IMPROVED`, `NOT_SMALLER`, `NOT_VERIFIED`, `FRESH_CHECK_FAILED`, ...) with statement counts and LLM calls is stored under `refinement` in `meta.json`.

### GitHub issues for real bugs (triage + filing)

Many divergences are not bugs but features CedarDB does not implement yet, and Cedar words that in many ways ("not implemented yet", "Not yet supported format pattern", "unknown function or overload", "argument of OFFSET must be a constant", ...). Before an issue is created, each reduced bug (status `DONE`) is triaged in two stages:

1. **Rules** (`KnownLimitations`): SQLSTATE `0A000`, a missing built-in type (unless the reproducer creates it) and the regexes in [`src/test/resources/known_limitations.txt`](src/test/resources/known_limitations.txt), matched against the first line of Cedar's error, give `KNOWN_LIMITATION`. An internal error (`XX...`) that no pattern matches gives `BUG`. Add patterns to the file; keep them strict, because a broad pattern hides real bugs.
2. **LLM** (`BugTriage`) for everything the rules don't decide, including all state mismatches: it gets the reproducer and the error or catalog diff and answers `BUG`, `KNOWN_LIMITATION` or `UNSURE`, plus an issue title and summary. Provider and model as for the reduction (`llm.provider` in `application.yaml`). Without an LLM (`-DbugRegistry.triageLlm=false`) or with an unparsable answer the verdict is `UNSURE`.

Only `BUG` gets an issue (`UNSURE` too with `-DbugRegistry.issueUnsure=true`). The verdict is stored under `triage` in `meta.json` and reused on later runs (`-DbugRegistry.retriage=true` triages again). An `UNSURE` whose reason is `LLM call failed: ...` (the LLM could not be asked at all, e.g. a broken CLI or an API outage) is no verdict and is triaged again on the next run. To overrule it, set `"triage": {"verdict": "BUG" | "KNOWN_LIMITATION", "source": "manual", "reason": "..."}` in `meta.json`; manual verdicts are never overwritten.

Before triage, the reproducer runs again on fresh containers. The issue therefore shows the error of the reproducer itself, and a bug the current Cedar image no longer has is not filed (`issue.status = NOT_REPRODUCED`). The issue contains the title, a summary, `reproducer.sql`, Cedar's error with the failing statement (or the catalog diff), the Cedar version and the signature. Every issue is also written as `issue.md` into the bug folder.

**One issue per bug, not per signature.** One Cedar bug often changes several catalog tables at once (e.g. `pg_constraint`, `key_column_usage` and `constraint_column_usage`, each with missing and extra rows: six signatures that always occur together), and the same cause can show up with different statements or messages (`GRANT ALL` and `REVOKE ALL` on a sequence). Before an issue is created:

1. **Grouping:** every registered signature that the reproducer produces as well, and whose own reproducer produces this bug too, goes into the same issue (all differences in the body, all signatures in the details). Their `meta.json` get the same issue with `status: GROUPED` and `groupedWith`.
2. **Existing issue:** if the bug or a bug of its group already has an issue (in `meta.json`, or on GitHub by its hidden marker `<!-- bug-signature: <id> -->` in the body or a comment), it is linked to it in `meta.json` (`EXISTING`, or `LINKED` for a bug of its group). Both directions are required because a reproducer often still produces bugs with other causes (e.g. a `NUMERIC` column in the reproducer of a `RETURNS TABLE` bug); a bug without reproducer can't be checked and is not grouped. To link to an existing issue the shared signature must also be specific: missing or extra rows without a column (e.g. `pg_constraint / MISSING_ROWS`) are produced by bugs with different causes, so for those the duplicate check decides.
3. **LLM duplicate check** (`DuplicateCheck`): the LLM compares the new report with the open issues of this tool and answers with the number of an issue with the same root cause or none. On a duplicate, the bug is linked to that issue in `meta.json` (`DUPLICATE`, with the reason) instead of opening a new one. When in doubt it answers "no duplicate", and an answer that names no open issue of this tool is ignored. Turn it off with `-DbugRegistry.duplicateCheck=false`.

The tool never comments on existing issues: linking a bug to an issue only changes `meta.json`. Filing is serialized within the test JVM, so two bugs of one group that run in parallel never both create an issue. Issues are found by listing the repository's issues, which is up to date immediately; only markers in comments rely on the search, which can lag about a minute behind.

```shell
GITHUB_TOKEN=... mvn test -Dtest='MigrationCompatibilityTest#createGithubIssue' -DbugRegistry.issues=true
```

Without `GITHUB_TOKEN`, or with `-Dgithub.dryRun=true`, only `issue.md` is written (dry run). The repository and labels are set by `github.repo` and `github.labels` in `application.yaml` (overridable with `-Dgithub.repo=owner/name`); a label for the kind (`cedar-error`, `postgres-only-error`, `catalog-mismatch`) is added. The token needs the *Issues: read and write* permission on that repository. `-DbugRegistry.only=...` works as above. To file issues automatically for new bugs during the compatibility test, add `-DbugRegistry.autoIssue=true`: after a successful auto reduction the bug is triaged and, if it is a real bug, filed right away.

**Progress output.** The delta test, the reduction, the refinement and the issue run print a line when a case starts and when it finishes, with its outcome and the totals so far, plus a heartbeat every minute with the cases that are still running:

```
[reduce 12/45 finished] DONE cedar_failure__42p07__... (18m10s): 91 -> 3 statements, 15924 -> 339 characters, 72 oracle runs
[reduce] 12/45 finished, 8 running | DONE 9, FLAKY 1, NOT_VERIFIED 2 | elapsed 41m02s, ETA ~1h13m
[reduce heartbeat] running: state_mismatch__pg_class__extra_rows__d9b6ddc1 (14m31s), ...
```

The names in brackets are `delta`, `reduce`, `refine` and `issue`; the delta outcomes are those of `results/outcomes.json`. To see only the progress: `mvn test ... | grep -E '^\[(delta|reduce|refine|issue)'`.

## Requirements

- Java 25
- Docker or another Docker-compatible container runtime
- Maven (or the included Maven Wrapper)
- For generation, triage and LLM reduction: either the Claude Code CLI (`claude`), installed and logged in (default `llm.provider: claude-code`), or an OpenRouter API key and network access to OpenRouter (`llm.provider: openrouter`)
- A CedarDB license key in `MY_LICENSE_KEY`

Docker must be running before using Testcontainers or the CedarDB service.

## Configuration

Runtime defaults are in [`src/main/resources/application.yaml`](src/main/resources/application.yaml). The test profile only supplies the license-key property in [`src/test/resources/application-test.yml`](src/test/resources/application-test.yml).

Important settings include:

| Setting | Current purpose |
| --- | --- |
| `llm.provider` | `claude-code` (default, local `claude` CLI) or `openrouter`; used for generation, triage, duplicate check and LLM reduction. |
| `claude-code.executable`, `claude-code.model`, `claude-code.timeout` | CLI to call, model (currently `claude-haiku-5-5`) and timeout per call for `claude-code`. |
| `openrouter.api-key` | OpenRouter bearer token (also from `OPENROUTER_API_KEY` for the reduction). |
| `openrouter.url` | OpenRouter chat-completions URL. |
| `openrouter.model` | Model used with `openrouter`. |
| `github.repo`, `github.labels` | Repository and base labels of the bug issues; the token comes from `GITHUB_TOKEN`. |
| `migration.output-dir` | Destination for generated migrations; currently `src/test/resources/migrations`. |
| `migration.generation-runs` | Number of generations per application start (300). |
| `migration.concurrency` | Generations running at the same time (8); 1 runs them one after another. |
| `MY_LICENSE_KEY` | License passed to CedarDB during tests. |
| `CEDAR_PASSWORD` | Optional CedarDB password override used by tests. |


## Quick start

### 1. Configure credentials

Export the CedarDB license before running tests:

```bash
export MY_LICENSE_KEY='your-cedardb-license'
```

If CedarDB uses a different password, also export:

```bash
export CEDAR_PASSWORD='your-cedardb-password'
```

Choose the LLM in `src/main/resources/application.yaml`: with the default `llm.provider: claude-code` the `claude` CLI must be installed and logged in; for `llm.provider: openrouter` configure the OpenRouter API key and model there or through equivalent Spring configuration.

### 2. Build and run the tests

```bash
./mvnw test
```

Test execution is configured for concurrent JUnit execution. Maven Surefire does not rerun failing tests (a `BUG` is a deterministic failure, and a rerun of a parameterized test runs the whole selection again); `-Dsurefire.rerunFailingTestsCount=1` turns reruns on.

To compile/package without executing tests:

```bash
./mvnw -DskipTests package
```

### 3. Generate migrations

Start the Spring Boot application:

```bash
./mvnw spring-boot:run
```

The `AppRunner` invokes generation 300 times. Successful files are written to `src/test/resources/migrations` (untested until the compatibility test ran them); statistics are written to the repository root. The application has no web server and exits on its own after the last run.

To change the model or generation behavior, update `llm.provider` and `claude-code.model` or `openrouter.model`, and the prompts/constants in `MigrationSqlGenerationService`.

## Project layout

```text
.
├── pom.xml                              Maven build and dependencies
├── docker-compose.yml                   Local PostgreSQL 16 service on port 5433
├── schema.sql                           PostgreSQL dump placeholder/reference
├── src/main/java/IDP_Jonas/
│   ├── IdpJonasApplication.java         Spring Boot entry point
│   ├── AppRunner.java                   300-run startup batch
│   ├── config/AppConfig.java            RestTemplate bean
│   ├── execution/                       MigrationExecutor, SqlScriptSplitter: runs a script statement by statement
│   ├── llm/                             LlmClient with ClaudeCodeLlmClient and OpenRouterLlmClient
│   ├── model/OpenRouterDto.java         OpenRouter request/response records
│   └── service/
│       ├── MigrationSqlGenerationService.java
│       └── ConcurrentMigrationGenerator.java   parallel generation runs
├── src/main/resources/application.yaml  Runtime configuration
├── results/outcomes.json                Outcome of the last run per migration
├── bug_registry/                        One folder per bug: reproducer, triage, issue
└── src/test/
    ├── java/IDP_Jonas/
    │   ├── MigrationCompatibilityTest.java       Cross-database integration tests
    │   ├── SystemCatalogQuery.java      Comparable state queries
    │   ├── DatabaseConnections.java     Connection pools per container (snapshots, migration runs)
    │   ├── Progress.java                Progress lines and heartbeat
    │   ├── state/                       Snapshots and diffs: DatabaseState, DataSnapshot, StateDiff, ExpressionNormalizer
    │   ├── bugs/                        Signatures, registry, known limitations, triage
    │   ├── issues/                      GitHub issue text and client
    │   ├── reduce/                      Reproducer reduction
    │   └── results/OutcomeStore.java    results/outcomes.json and the migration selection
    └── resources/
        ├── migrations/                  All migrations (never moved)
        └── known_limitations.txt        Error patterns of known Cedar limitations
```

## Limitations and operational notes

- The generator only proves that a script executes on PostgreSQL 16 before saving it. It does not automatically prove CedarDB compatibility; the compatibility test does that later.
- The compatibility comparison is intentionally based on selected catalog queries. Disabled queries document known representation differences and are not part of the assertion.
- The generated statistics files are historical experiment artifacts and are not produced by the compatibility test itself.

## Troubleshooting

### Docker/Testcontainers cannot start

Check that Docker is running and that the current user can access the Docker socket. If the failure concerns CedarDB, verify access to the private registry/image and provide `MY_LICENSE_KEY`.

### CedarDB fails during startup

Set `CEDAR_PASSWORD` to the password expected by the image and make sure `MY_LICENSE_KEY` is exported. The tests pass both values into the CedarDB container.

### Which migrations ran, and how did they end?

Look up the file name in `results/outcomes.json`. A test run only adds or updates entries there; the migration files never move.

### Generation fails repeatedly

Inspect the last PostgreSQL error printed by `MigrationSqlGenerationService`, verify the OpenRouter URL/key/model, and check the corresponding `migration_stats_<model>.json` file. Each generation has at most three attempts.
