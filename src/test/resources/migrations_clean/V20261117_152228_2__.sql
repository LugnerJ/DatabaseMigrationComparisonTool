DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'draft'
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES users(id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER DEFAULT 1,
    tags VARCHAR(100)[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Initial System Setup', 'Core infrastructure migration', 50000.00, 'active');
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Configure database settings', 5, ARRAY['infrastructure', 'database']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Setup authentication middleware', 12, ARRAY['security', 'backend']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Initialize logging service', 3, ARRAY['devops', 'monitoring']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Create backup rotation scripts', 8, ARRAY['ops', 'backup']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Audit current permissions', 4, ARRAY['security', 'audit']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Review query performance', 6, ARRAY['performance', 'optimization']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Implement data sanitization', 10, ARRAY['security', 'validation']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Configure TLS encryption', 7, ARRAY['security', 'networking']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Load initial seed data', 2, ARRAY['dev', 'data']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Design user dashboard', 15, ARRAY['frontend', 'ui']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Integrate API documentation', 4, ARRAY['documentation', 'api']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Write unit tests for core modules', 20, ARRAY['testing', 'qa']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Configure CI pipeline', 9, ARRAY['devops', 'ci-cd']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Set up monitoring alerts', 5, ARRAY['monitoring', 'alerts']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Optimize index usage', 7, ARRAY['performance', 'database']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Document deployment steps', 3, ARRAY['documentation', 'ops']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Setup error tracking', 4, ARRAY['monitoring', 'bugs']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Manage secret keys', 2, ARRAY['security', 'keys']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Cleanup temporary files', 1, ARRAY['maintenance', 'storage']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Update dependency versions', 5, ARRAY['maintenance', 'update']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Refactor legacy code blocks', 12, ARRAY['refactoring', 'code']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Prepare release notes', 2, ARRAY['release', 'doc']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Finalize staging environment', 8, ARRAY['infrastructure', 'staging']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Validate production firewall', 6, ARRAY['security', 'network']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Execute load testing', 10, ARRAY['qa', 'testing']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Create database snapshots', 4, ARRAY['backup', 'database']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Verify system uptime', 2, ARRAY['monitoring', 'uptime']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Cleanup old logs', 1, ARRAY['storage', 'maintenance']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Update local config files', 1, ARRAY['dev', 'config']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Enable rate limiting', 5, ARRAY['security', 'network']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Optimize connection pool', 4, ARRAY['database', 'performance']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Review access logs', 3, ARRAY['audit', 'security']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Synchronize time servers', 1, ARRAY['ops', 'clock']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Check disk usage', 1, ARRAY['monitoring', 'storage']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Apply security patches', 6, ARRAY['security', 'updates']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Test session persistence', 4, ARRAY['testing', 'app']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Analyze slow queries', 7, ARRAY['database', 'performance']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Refine cache strategy', 5, ARRAY['optimization', 'web']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Verify backup integrity', 3, ARRAY['backup', 'qa']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Configure log rotation', 2, ARRAY['devops', 'storage']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Setup proxy headers', 2, ARRAY['network', 'security']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Clean up unused schemas', 2, ARRAY['database', 'cleanup']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Improve search indexing', 8, ARRAY['performance', 'search']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Update SSL certificates', 2, ARRAY['security', 'certs']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Review user roles', 3, ARRAY['security', 'management']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Implement cross-origin policies', 3, ARRAY['security', 'api']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Test failover mechanisms', 6, ARRAY['ops', 'reliability']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Audit external dependencies', 4, ARRAY['security', 'audit']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Prepare environment variables', 1, ARRAY['devops', 'config']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Finalize performance baseline', 5, ARRAY['performance', 'qa']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Update global search config', 2, ARRAY['search', 'config']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Migrate static assets', 4, ARRAY['deployment', 'web']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Optimize image compression', 3, ARRAY['performance', 'ui']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Setup CDN integration', 7, ARRAY['web', 'infrastructure']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Review error logs', 2, ARRAY['monitoring', 'bugs']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Verify account lockouts', 2, ARRAY['security', 'users']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Update contact information', 1, ARRAY['info', 'user']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Audit public datasets', 3, ARRAY['security', 'data']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Consolidate config settings', 4, ARRAY['config', 'clean']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Improve logging context', 3, ARRAY['devops', 'logging']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Set default timeouts', 2, ARRAY['performance', 'network']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Refine database triggers', 5, ARRAY['database', 'logic']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Remove deprecated tables', 2, ARRAY['database', 'maintenance']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Verify encoding standards', 2, ARRAY['data', 'encoding']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Test recovery procedures', 5, ARRAY['backup', 'ops']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Configure load balancer', 6, ARRAY['network', 'infrastructure']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Update firewall rules', 3, ARRAY['security', 'firewall']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Sync database clocks', 1, ARRAY['ops', 'clock']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Test email notifications', 2, ARRAY['testing', 'user']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Review user feedback', 3, ARRAY['product', 'feedback']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Update system icons', 2, ARRAY['design', 'ui']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Enable compression', 2, ARRAY['web', 'performance']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Audit API usage', 4, ARRAY['audit', 'api']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Verify password hashing', 3, ARRAY['security', 'auth']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Cleanup cache entries', 1, ARRAY['storage', 'performance']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Refactor UI components', 8, ARRAY['frontend', 'refactoring']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Check memory leaks', 6, ARRAY['performance', 'debug']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Sync user profiles', 2, ARRAY['data', 'users']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Automate DB vacuuming', 3, ARRAY['database', 'ops']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Verify log permissions', 2, ARRAY['security', 'logs']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Update documentation portal', 4, ARRAY['documentation', 'web']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Setup SSO provider', 10, ARRAY['security', 'sso']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Test multi-region latency', 5, ARRAY['network', 'testing']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Refresh test datasets', 3, ARRAY['qa', 'data']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Review storage costs', 2, ARRAY['finops', 'storage']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Implement auto-scaling', 12, ARRAY['infrastructure', 'cloud']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Verify security audit logs', 4, ARRAY['security', 'audit']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Check database locks', 3, ARRAY['database', 'performance']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Consolidate CSS files', 2, ARRAY['frontend', 'performance']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Update system status page', 2, ARRAY['ops', 'dashboard']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Cleanup git branches', 1, ARRAY['dev', 'versioning']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Setup auto-backup alerts', 3, ARRAY['backup', 'monitoring']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Test mobile responsiveness', 5, ARRAY['frontend', 'mobile']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Verify data privacy compliance', 6, ARRAY['security', 'legal']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Review service level objectives', 3, ARRAY['management', 'ops']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Update search engine robots', 1, ARRAY['seo', 'web']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Improve accessibility contrast', 4, ARRAY['ui', 'accessibility']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Clean up temp workspace', 1, ARRAY['storage', 'dev']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'Deploy final migration', 5, ARRAY['deployment', 'production']);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, tags) VALUES (1, 1, 'System post-mortem review', 4, ARRAY['management', 'review'])