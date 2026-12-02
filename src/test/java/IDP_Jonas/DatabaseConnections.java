package IDP_Jonas;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.jdbc.datasource.DelegatingDataSource;
import org.springframework.jdbc.datasource.DriverManagerDataSource;

import javax.sql.DataSource;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * The connections to one database container, split by purpose:
 * <ul>
 *     <li>{@link #catalog()}: a small pool for the catalog snapshots, the probes and the resets. Every snapshot runs
 *     about 60 queries; without the pool each of them would open (and authenticate) a connection of its own.</li>
 *     <li>{@link #migrations()}: a new connection per migration run, closed afterwards, so what a migration does to
 *     its session ({@code SET ROLE}, {@code SET search_path}, an open transaction) never reaches the snapshots or the
 *     next migration.</li>
 * </ul>
 * Both delegate, so a restarted container can take over ({@link #retarget}) without replacing the templates and
 * executors that use them.
 */
final class DatabaseConnections implements AutoCloseable {

    private static final AtomicInteger POOLS = new AtomicInteger();

    private final DelegatingDataSource catalog = new DelegatingDataSource();
    private final DelegatingDataSource migrations = new DelegatingDataSource();
    private final NamedParameterJdbcTemplate template;
    private HikariDataSource pool;

    DatabaseConnections(String jdbcUrl, String user, String password) {
        retarget(jdbcUrl, user, password);
        template = new NamedParameterJdbcTemplate(catalog);
    }

    /** Points both data sources at another server, e.g. a restarted container; closes the old pool. */
    synchronized void retarget(String jdbcUrl, String user, String password) {
        HikariConfig config = new HikariConfig();
        config.setJdbcUrl(jdbcUrl);
        config.setUsername(user);
        config.setPassword(password);
        config.setPoolName("catalog-" + POOLS.incrementAndGet());
        // the snapshot of Postgres and Cedar run in parallel, each on its own pool; 2 leaves room for a probe
        config.setMaximumPoolSize(2);
        config.setMinimumIdle(0);
        config.setConnectionTimeout(10_000);
        // a server that died or was restarted: a broken connection is replaced instead of failing every query
        config.setConnectionTestQuery("SELECT 1");
        config.setInitializationFailTimeout(-1);
        HikariDataSource old = pool;
        pool = new HikariDataSource(config);
        catalog.setTargetDataSource(pool);
        migrations.setTargetDataSource(new DriverManagerDataSource(jdbcUrl, user, password));
        if (old != null) {
            old.close();
        }
    }

    DataSource catalog() {
        return catalog;
    }

    DataSource migrations() {
        return migrations;
    }

    NamedParameterJdbcTemplate template() {
        return template;
    }

    @Override
    public synchronized void close() {
        if (pool != null) {
            pool.close();
        }
    }
}
