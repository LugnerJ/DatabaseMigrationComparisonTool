package IDP_Jonas.reduce;

import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.parallel.Execution;
import org.junit.jupiter.api.parallel.ExecutionMode;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.jdbc.datasource.DriverManagerDataSource;
import org.testcontainers.containers.PostgreSQLContainer;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

/**
 * Runs the reset against a real Postgres. The tests share one container and clean up after themselves; they run one
 * after another, because a reset in one test would drop what another test just created.
 */
@Execution(ExecutionMode.SAME_THREAD)
class DatabaseResetterTest {

    private static PostgreSQLContainer<?> postgres;
    private static NamedParameterJdbcTemplate template;
    private static JdbcTemplate jdbc;

    @BeforeAll
    static void startPostgres() {
        postgres = new PostgreSQLContainer<>("postgres:16-alpine");
        postgres.start();
        template = new NamedParameterJdbcTemplate(
                new DriverManagerDataSource(postgres.getJdbcUrl(), postgres.getUsername(), postgres.getPassword()));
        jdbc = template.getJdbcTemplate();
    }

    @AfterAll
    static void stopPostgres() {
        postgres.stop();
    }

    private static List<String> databases() {
        return jdbc.queryForList("SELECT datname FROM pg_database ORDER BY datname", String.class);
    }

    @Test
    void dropsDatabasesRolesAndObjectsTheMigrationCreated() {
        List<String> databasesBefore = databases();
        DatabaseResetter resetter = new DatabaseResetter(template);

        jdbc.execute("CREATE ROLE reset_test_owner");
        jdbc.execute("CREATE DATABASE reset_test_db OWNER reset_test_owner");
        jdbc.execute("CREATE TABLE reset_test_table (id int)");
        jdbc.execute("GRANT USAGE ON SCHEMA public TO reset_test_owner");

        resetter.reset();

        assertThat(databases()).isEqualTo(databasesBefore);
        assertThat(jdbc.queryForList("SELECT rolname FROM pg_roles WHERE rolname = 'reset_test_owner'"))
                .isEmpty();
        assertThat(resetter.restarts()).isZero();
    }

    @Test
    void restartsWhenTheResetCannotRestoreTheBaseline() {
        DatabaseResetter resetter = new DatabaseResetter(template, () -> {
            // stands in for a new container: makes the database clean again
            jdbc.execute("ALTER DATABASE reset_test_template IS_TEMPLATE false");
            jdbc.execute("DROP DATABASE reset_test_template");
        });
        // a template database cannot be dropped, so neither the soft nor the hard reset gets rid of it
        jdbc.execute("CREATE DATABASE reset_test_template IS_TEMPLATE true");

        resetter.reset();

        assertThat(resetter.restarts()).isEqualTo(1);
        assertThat(databases()).doesNotContain("reset_test_template");
    }

    @Test
    void throwsWithoutRestartWhenTheResetCannotRestoreTheBaseline() {
        DatabaseResetter resetter = new DatabaseResetter(template);
        jdbc.execute("CREATE DATABASE reset_test_template_2 IS_TEMPLATE true");
        try {
            assertThatThrownBy(resetter::reset)
                    .isInstanceOf(DatabaseResetter.ResetFailedException.class)
                    .hasMessageContaining("Databases still there: [reset_test_template_2]");
        } finally {
            jdbc.execute("ALTER DATABASE reset_test_template_2 IS_TEMPLATE false");
            jdbc.execute("DROP DATABASE reset_test_template_2");
        }
    }
}
