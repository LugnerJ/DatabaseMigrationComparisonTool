# IDP-Jonas

IDP-Jonas is a Spring Boot/Maven test harness for evaluating PostgreSQL migrations against CedarDB. It can generate migration SQL with an OpenRouter-hosted language model, validate the SQL on PostgreSQL 16, and compare the resulting database state in PostgreSQL and CedarDB.

The project has two related workflows:

1. Generate PostgreSQL migration scripts with an LLM and save the scripts that pass PostgreSQL execution.
2. Execute migration scripts against PostgreSQL and CedarDB, then compare their catalog-state changes to identify compatibility problems.

## What is implemented

### Migration generation

`MigrationSqlGenerationService`:

- sends a migration request to the configured OpenRouter chat-completions endpoint;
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

For each migration, the test captures selected PostgreSQL system-catalog and `information_schema` results before and after execution. It calculates the delta for each query and asserts that CedarDB produces the same delta as PostgreSQL.

The tests also check database stability after execution, including invalid indexes, broken public views, and hanging `idle in transaction` sessions. There is also a sequential-migration test that executes the migration corpus without restarting the databases and compares the final accumulated state. A smaller set of migrations is tested in fresh, separately created containers as well.

### Migration corpus and classifications

SQL files are stored under `src/test/resources`:

| Directory | Meaning |
| --- | --- |
| `migrations_clean` | Migrations queued for compatibility testing and newly generated PostgreSQL-valid migrations. |
| `migrations_success` | Migrations that completed successfully and matched in both databases. |
| `migrations_unsupported` | Migrations using CedarDB features that are not implemented or supported yet. |
| `migrations_type_errors` | Migrations rejected because of incompatible or unsupported types. |
| `known_issues` | Migrations that hit a known CedarDB compatibility issue. |

When the parameterized compatibility test handles a migration successfully, it moves the file from `migrations_clean` to `migrations_success`. When CedarDB reports a recognized unsupported feature or type issue, it moves the file to the corresponding diagnostic directory and aborts that individual case. Consequently, running the full test suite changes files in the test-resource directories; review those changes before committing them.

`SystemCatalogQuery` defines the state queries used by the comparison. Queries can be enabled or disabled individually where PostgreSQL and CedarDB expose different representations or where the result is not currently comparable.

### Bug signatures and the bug registry

Every divergence between PostgreSQL and CedarDB is reduced to a `BugSignature` that decides what counts as "the same bug":

| Kind | Signature |
| --- | --- |
| `CEDAR_FAILURE` (Cedar fails, Postgres succeeds) | SQLSTATE + first line of the error with quoted names, literals and numbers replaced by `?` + statement type (`CREATE INDEX`, `ALTER TABLE ADD COLUMN`, ...) |
| `POSTGRES_ONLY_FAILURE` (Postgres fails, Cedar succeeds) | same fields, taken from the PostgreSQL error |
| `STATE_MISMATCH` (both succeed, catalog delta differs) | system table + diff kind (`MISSING_ROWS`, `EXTRA_ROWS`, `VALUE_DIFF`, `QUERY_FAILED`) + for value diffs one differing column, e.g. `pg_attribute / VALUE_DIFF / [attnotnull]`; for `QUERY_FAILED` the database and the normalized error, e.g. `infoSchemaColumns / QUERY_FAILED / [cedar: invalid number format for integer: no digits found in "?"]` |

A Cedar error saying a feature is not implemented (`... not implemented yet`, `... not yet implemented`, `... has not been implemented`) is a known gap, not a bug: it gets no signature, is not registered or reduced, the migration moves to `migrations_unsupported`, and the test is skipped instead of failing.

`DatabaseState.diff()` reports every differing system table. A catalog query that fails in only one database (for example Cedar's `information_schema.columns` as soon as a table has an `INTERVAL` column) does not abort the snapshot: the error is kept instead of the rows and reported as `QUERY_FAILED`, so the migration is registered as a bug instead of ending as a test error. A query that fails in both databases is not compared. Rows are compared as multisets; a PostgreSQL row and a CedarDB row with the same key columns (`SystemCatalogQuery` key columns) are reported as a `VALUE_DIFF` instead of one missing and one extra row. One system table can therefore yield several signatures: one for missing rows, one for extra rows and one per differing column. A column that differs in many rows, or together with other columns, is still one signature, so every type of mismatch gets exactly one reproducer.

Each signature gets one folder, separated by category:

```
bug_registry/
  execution_failures/<signature-id>/   CEDAR_FAILURE, POSTGRES_ONLY_FAILURE
  state_mismatches/<signature-id>/     STATE_MISMATCH
```

Each folder holds `meta.json` (signature, hit counter, all migrations that hit it, error or the diff rows of exactly this mismatch from the first hit) and `original.sql` (the first migration that hit it). `Files.createDirectory` is the claim, so only the first migration with a new signature is stored, even with parallel tests; later hits only add to the counter. The compatibility test registers every divergence automatically. To (re)fill the registry from `known_issues/` without moving files:

```shell
mvn test -Dtest='MigrationCompatibilityTest#fillBugRegistryFromKnownIssues' -DbugRegistry.fill=true
```

`-DbugRegistry.dir=...` changes the registry location.

### Minimal reproducers (oracle + mechanical reduction)

`Reducer` shrinks the `original.sql` of a registered bug to `reproducer.sql` without an LLM. The `ReproducerOracle` answers one question per candidate: does it still produce the target signature, and does it still run cleanly on PostgreSQL? For `POSTGRES_ONLY_FAILURE`, only the last statement may fail. Steps:

1. Run the original twice; if the outcomes differ it is marked `FLAKY` and not reduced.
2. Drop everything after the statement where the bug appears. For state mismatches this is the shortest prefix that still shows the mismatch, found by binary search.
3. Remove halves, then quarters, and so on, of the remaining statements (delta debugging). The bug statement is kept.
4. Inside statements, remove CREATE TABLE columns and constraints, column clauses (`NOT NULL`, `DEFAULT`, `REFERENCES`, ...) and ALTER TABLE actions.

Steps 3 and 4 repeat until nothing more can be removed, and the result is verified on two more runs. Every candidate starts on a clean database: `DatabaseResetter` drops everything a migration can add (including new databases, with `DROP DATABASE ... WITH (FORCE)`), then checks the reset by comparing a full catalog snapshot with the snapshot taken on the fresh container; a new database that is still there counts as a difference, because the snapshot does not compare `pg_database`. If the snapshots differ, it recreates `public` (restoring the baseline's comment on it, which Cedar does not have) and checks again. If they still differ, for example because Cedar cannot run `DROP OWNED BY` and a role with privileges on `public` stays behind, the container is replaced by a freshly started one, which becomes the new baseline; a candidate is never judged on a dirty database. Hard resets and restarts are counted under `reduction` in `meta.json`. The final check in fresh containers has no restart and fails instead. The outcome (status, statement counts, oracle runs, log) is stored under `reduction` in `meta.json`.

**Automatic reduction.** When the compatibility test (or the `known_issues` fill) registers a *new* signature, it reduces that bug right away on the same containers, after the test's own checks. The baseline for the reset is taken before the migration runs. A failed reduction is logged and stored in `meta.json`, but does not change the test's result. Turn it off with `-DbugRegistry.autoReduce=false`. Add `-DbugRegistry.llm=true` to include the LLM loop.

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

Only `BUG` gets an issue (`UNSURE` too with `-DbugRegistry.issueUnsure=true`). The verdict is stored under `triage` in `meta.json` and reused on later runs (`-DbugRegistry.retriage=true` triages again). To overrule it, set `"triage": {"verdict": "BUG" | "KNOWN_LIMITATION", "source": "manual", "reason": "..."}` in `meta.json`; manual verdicts are never overwritten.

Before triage, the reproducer runs again on fresh containers. The issue therefore shows the error of the reproducer itself, and a bug the current Cedar image no longer has is not filed (`issue.status = NOT_REPRODUCED`). The issue contains the title, a summary, `reproducer.sql`, Cedar's error with the failing statement (or the catalog diff), the Cedar version and the signature. A hidden marker `<!-- bug-signature: <id> -->` at the end of the body plus the `issue` entry in `meta.json` (`number`, `url`) prevent duplicates. Every issue is also written as `issue.md` into the bug folder.

```shell
GITHUB_TOKEN=... mvn test -Dtest='MigrationCompatibilityTest#createGithubIssue' -DbugRegistry.issues=true
```

Without `GITHUB_TOKEN`, or with `-Dgithub.dryRun=true`, only `issue.md` is written (dry run). The repository and labels are set by `github.repo` and `github.labels` in `application.yaml` (overridable with `-Dgithub.repo=owner/name`); a label for the kind (`cedar-error`, `postgres-only-error`, `catalog-mismatch`) is added. The token needs the *Issues: read and write* permission on that repository. `-DbugRegistry.only=...` works as above. To file issues automatically for new bugs during the compatibility test, add `-DbugRegistry.autoIssue=true`: after a successful auto reduction the bug is triaged and, if it is a real bug, filed right away.

**Progress output.** The delta test, the registry fill, the reduction and the refinement print a line when a case starts and when it finishes, with its outcome and the totals so far, plus a heartbeat every minute with the cases that are still running:

```
[reduce 12/45 finished] DONE cedar_failure__42p07__... (18m10s): 91 -> 3 statements, 15924 -> 339 characters, 72 oracle runs
[reduce] 12/45 finished, 8 running | DONE 9, FLAKY 1, NOT_VERIFIED 2 | elapsed 41m02s, ETA ~1h13m
[reduce heartbeat] running: state_mismatch__pg_class__extra_rows__d9b6ddc1 (14m31s), ...
```

The names in brackets are `delta`, `fill`, `reduce`, `refine` and `issue`; the delta outcomes are `SUCCESS`, `MISMATCH`, `EXECUTION_FAILURE`, `UNSUPPORTED`, `TYPE_ERROR`, `KNOWN_ISSUE`, `LICENSE_MISSING` and `ERROR`. To see only the progress: `mvn test ... | grep -E '^\[(delta|fill|reduce|refine|issue)'`.

## Requirements

- Java 25
- Docker or another Docker-compatible container runtime
- Maven (or the included Maven Wrapper)
- Network access to the configured OpenRouter endpoint for generation and an Openrouter API key
- A CedarDB license key in `MY_LICENSE_KEY`

Docker must be running before using Testcontainers or the CedarDB service.

## Configuration

Runtime defaults are in [`src/main/resources/application.yaml`](src/main/resources/application.yaml). The test profile only supplies the license-key property in [`src/test/resources/application-test.yml`](src/test/resources/application-test.yml).

Important settings include:

| Setting | Current purpose |
| --- | --- |
| `openrouter.api-key` | OpenRouter bearer token used by migration generation. |
| `openrouter.url` | OpenRouter chat-completions URL. |
| `openrouter.model` | Model used for generation. |
| `migration.output-dir` | Destination for generated migrations; currently `src/test/resources/migrations_clean`. |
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

Configure the OpenRouter API key and model in `src/main/resources/application.yaml` or through equivalent Spring configuration.

### 2. Build and run the tests

```bash
./mvnw test
```

Test execution is configured for concurrent JUnit execution and Maven Surefire retries failing tests up to three times.

To compile/package without executing tests:

```bash
./mvnw -DskipTests package
```

### 3. Generate migrations

Start the Spring Boot application:

```bash
./mvnw spring-boot:run
```

The `AppRunner` invokes generation 300 times. Successful files are written to `src/test/resources/migrations_clean`; statistics are written to the repository root. Stop the application after the batch completes.

To change the model or generation behavior, update `openrouter.model` and the prompts/constants in `MigrationSqlGenerationService`.

## Project layout

```text
.
├── pom.xml                              Maven build and dependencies
├── docker-compose.yml                   Local PostgreSQL 16 service
├── schema.sql                           PostgreSQL dump placeholder/reference
├── src/main/java/IDP_Jonas/
│   ├── IdpJonasApplication.java         Spring Boot entry point
│   ├── AppRunner.java                   300-run startup batch
│   ├── config/AppConfig.java            RestTemplate bean
│   ├── model/OpenRouterDto.java         OpenRouter request/response records
│   └── service/
│       └── MigrationSqlGenerationService.java
├── src/main/resources/application.yaml  Runtime configuration
└── src/test/
    ├── java/IDP_Jonas/
    │   ├── MigrationCompatibilityTest.java       Cross-database integration tests
    │   └── SystemCatalogQuery.java      Comparable state queries
    └── resources/                       Migration corpus and classifications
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

### A migration disappears from `migrations_clean`

This is expected when `MigrationCompatibilityTest` classifies it. Inspect `migrations_success`, `migrations_unsupported`, `migrations_type_errors`, or `known_issues`; the test logs the reason before moving the file.

### Generation fails repeatedly

Inspect the last PostgreSQL error printed by `MigrationSqlGenerationService`, verify the OpenRouter URL/key/model, and check the corresponding `migration_stats_<model>.json` file. Each generation has at most three attempts.
