package IDP_Jonas.bugs;

import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;

import static org.assertj.core.api.Assertions.assertThat;

class StatementTypeTest {

    @ParameterizedTest
    @CsvSource(delimiter = '|', quoteCharacter = '`', value = {
            "CREATE TABLE orders (id int)                                         | CREATE TABLE",
            "create unique index concurrently idx on t (a)                         | CREATE INDEX",
            "CREATE OR REPLACE FUNCTION f() RETURNS int AS $$ select 1 $$ LANGUAGE sql | CREATE FUNCTION",
            "CREATE MATERIALIZED VIEW mv AS SELECT 1                               | CREATE MATERIALIZED VIEW",
            "CREATE TEMP TABLE t (a int)                                           | CREATE TABLE",
            "-- comment\\n/* block */ CREATE SCHEMA s                               | CREATE SCHEMA",
            "ALTER TABLE orders ADD COLUMN note text                                | ALTER TABLE ADD COLUMN",
            "ALTER TABLE public.orders ADD note text                               | ALTER TABLE ADD COLUMN",
            "ALTER TABLE ONLY \"My Table\" ADD CONSTRAINT pk PRIMARY KEY (id)      | ALTER TABLE ADD CONSTRAINT",
            "ALTER TABLE IF EXISTS t ADD FOREIGN KEY (a) REFERENCES u (b)          | ALTER TABLE ADD CONSTRAINT",
            "ALTER TABLE t ALTER COLUMN a TYPE bigint                              | ALTER TABLE ALTER COLUMN TYPE",
            "ALTER TABLE t ALTER a SET DATA TYPE bigint                            | ALTER TABLE ALTER COLUMN TYPE",
            "ALTER TABLE t ALTER COLUMN a SET NOT NULL                             | ALTER TABLE ALTER COLUMN SET NOT NULL",
            "ALTER TABLE t ALTER COLUMN a SET DEFAULT 1                            | ALTER TABLE ALTER COLUMN SET DEFAULT",
            "ALTER TABLE t RENAME COLUMN a TO b                                    | ALTER TABLE RENAME COLUMN",
            "ALTER TABLE t RENAME TO u                                             | ALTER TABLE RENAME",
            "ALTER TABLE t ENABLE ROW LEVEL SECURITY                               | ALTER TABLE ENABLE ROW",
            "ALTER TABLE t OWNER TO bob                                            | ALTER TABLE OWNER TO",
            "ALTER TABLE t DROP CONSTRAINT c                                       | ALTER TABLE DROP CONSTRAINT",
            "ALTER TYPE mood ADD VALUE 'meh'                                       | ALTER TYPE ADD VALUE",
            "ALTER DEFAULT PRIVILEGES IN SCHEMA s GRANT SELECT ON TABLES TO r      | ALTER DEFAULT PRIVILEGES",
            "ALTER ROLE bob WITH LOGIN                                             | ALTER ROLE WITH",
            "GRANT SELECT, INSERT ON orders TO bob                                 | GRANT ON TABLE",
            "GRANT USAGE ON SCHEMA s TO bob                                        | GRANT ON SCHEMA",
            "GRANT SELECT ON ALL TABLES IN SCHEMA s TO bob                         | GRANT ON ALL TABLES",
            "GRANT app_readonly TO bob                                             | GRANT ROLE",
            "REVOKE ALL ON SEQUENCE s FROM bob                                     | REVOKE ON SEQUENCE",
            "COMMENT ON COLUMN t.a IS 'x'                                          | COMMENT ON COLUMN",
            "DROP INDEX IF EXISTS idx                                              | DROP INDEX",
            "SET ROLE bob                                                          | SET ROLE",
            "SET search_path TO s                                                  | SET",
            "insert into t values (1)                                              | INSERT",
            "COMMIT                                                                | COMMIT",
    })
    void classifiesStatements(String sql, String expected) {
        assertThat(StatementType.of(sql.replace("\\n", "\n"))).isEqualTo(expected);
    }
}
