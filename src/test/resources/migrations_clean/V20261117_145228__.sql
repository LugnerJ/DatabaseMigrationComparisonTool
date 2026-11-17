DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE TABLE users_system (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data VARCHAR(1000),
    department_code VARCHAR(20),
    access_level INTEGER DEFAULT 1,
    phone_number VARCHAR(30)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description VARCHAR(2000),
    owner_id INTEGER REFERENCES users_system(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    tags VARCHAR(500)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_system(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details VARCHAR(4000),
    assigned_to INTEGER REFERENCES users_system(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    category VARCHAR(100)
);
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
INSERT INTO users_system (username, email, department_code) VALUES ('admin_user', 'admin@corp.local', 'DEPT_01');
INSERT INTO projects (name, description, status) VALUES ('Initial Migration', 'Setting up the infrastructure', 'ACTIVE');
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Setup DB', 'Initialize schemas and users', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Security Audit', 'Review the permissions', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Data Import', 'Load initial records', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'API Integration', 'Connect to middleware', 20);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'UI Components', 'Design main dashboard', 15);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Auth Module', 'Implement OAuth2 flows', 25);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Logging', 'Configure centralized logs', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Cache Layer', 'Redis implementation', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Cleanup', 'Remove temporary files', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Backup Routine', 'Automated nightly dump', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Monitoring', 'Prometheus setup', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Testing Unit', 'Writing unit tests', 30);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Integration Tests', 'E2E testing', 20);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Docs', 'Technical documentation', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Deployment', 'CI/CD pipeline', 12);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Versioning', 'Git tagging', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Maintenance', 'Patching dependencies', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Optimization', 'SQL index tuning', 7);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Support', 'Client communications', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Legal', 'Licensing', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Compliance', 'GDPR checks', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Final Review', 'Management signoff', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Release', 'Production push', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Post-mortem', 'Review of project', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Knowledge Base', 'Update wiki', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Onboarding', 'Train new staff', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Scaling', 'Load testing', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Disaster Recovery', 'Drill exercise', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Feedback', 'Client survey', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Legacy Support', 'Bridge to old system', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Hotfix Queue', 'Bug tracking', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Refactoring', 'Cleaning up code', 15);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Security Patches', 'OS hardening', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Assets', 'CDN configuration', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Analytics', 'Event tracking', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Cloud Sync', 'S3 storage', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Email Templates', 'Transactional mailer', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Permissions', 'RBAC roles', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Database Migration', 'Schema evolution', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Configuration', 'Env variables', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Validation', 'Input scrubbing', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Formatting', 'Style consistency', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Compression', 'Asset minification', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Localization', 'Translation files', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Network', 'Firewall rules', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Certificates', 'SSL renewal', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Encryption', 'Data at rest', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Validation', 'Schema checks', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Audit Trails', 'User logs', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Metrics', 'Dashboard widgets', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Caching', 'Query results', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Session Store', 'Distributed session', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Queue Management', 'Background jobs', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Worker Nodes', 'Scaling configuration', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Timeout Handling', 'Graceful shutdown', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Circuit Breaker', 'Resilience patterns', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Rate Limiting', 'API protection', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Sanitization', 'Script injection', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Access Logs', 'Parsing logs', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'DB Connection Pool', 'Max connections', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Query Profiling', 'Identify slow paths', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Query Cache', 'Index optimization', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Entity Mapping', 'ORM config', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Data Normalization', 'Cleanup', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Referential Integrity', 'Constraint review', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Schema Validation', 'Field check', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Deployment Script', 'Bash automation', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'DevOps Tooling', 'Internal utilities', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'VPC Config', 'Networking', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Subnet Rules', 'Isolation', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Route Tables', 'Gateway traffic', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Load Balancer', 'Traffic distribution', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Health Checks', 'Auto recovery', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Node Health', 'Heartbeat', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Storage Attach', 'Disk mapping', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Snapshots', 'Backups', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Image Registry', 'Container store', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Secret Manager', 'Key rotation', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Environment Var', 'Inject config', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Build Pipeline', 'Compile sources', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Test Pipeline', 'Run suites', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Deploy Pipeline', 'Update server', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Cleanup Pipeline', 'Delete artifacts', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Log Aggregator', 'ELK stack', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Metrics Collector', 'Telegraf', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Alerting System', 'SMS/Email/Webhook', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Dashboard', 'Grafana', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Alert Manager', 'Rule definition', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Uptime Monitor', 'Ping checks', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'SSL Provider', 'LetsEncrypt', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Domain Setup', 'DNS records', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'CORS Config', 'Whitelist', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Security Headers', 'CSP/HSTS', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Auth Token', 'JWT handling', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'User Session', 'Cookie domain', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'User Profile', 'Edit page', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Dashboard View', 'Stats display', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Project View', 'Task list', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Search UI', 'Input logic', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Global Filter', 'State sync', 2);