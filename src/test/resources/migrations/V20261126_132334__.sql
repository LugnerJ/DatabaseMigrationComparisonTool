DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'draft'
);
CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    name VARCHAR(100) NOT NULL,
    metadata TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    task_type VARCHAR(50),
    tags TEXT,
    revision_count INTEGER DEFAULT 0,
    blocked_by INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (owner_id, title, description) VALUES (1, 'Initial Project', 'Migration Setup');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Setup DB', 'Initialize schema migration');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Seed Data', 'Insert initial configuration');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'User Roles', 'Apply grant permissions');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Backup', 'Run full cluster backup');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Testing', 'Run unit and integration tests');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Optimization', 'Index and performance tuning');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Logging', 'Enable audit trail');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Documentation', 'Generate API specs');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Monitoring', 'Configure Prometheus');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Security', 'Final audit');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Cleanup', 'Remove staging data');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Deploy', 'Move to production');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Scale', 'Provision resources');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Support', 'Customer success setup');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Migration', 'Database schema migration');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Analytics', 'Configure dashboards');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Cache', 'Setup Redis');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'CDN', 'Configure static assets');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'DNS', 'Update record entries');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'LoadBal', 'Configure traffic');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Health', 'Setup heartbeats');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Alerts', 'Configure PagerDuty');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Secrets', 'Inject Vault keys');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Proxy', 'Configure Nginx');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'VPN', 'Secure internal network');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Metrics', 'Setup Grafana');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Tracing', 'Implement Jaeger');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Events', 'Configure Kafka');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Worker', 'Queue processing');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Storage', 'Setup S3 buckets');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Mail', 'Configure SMTP server');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'CI', 'Run Jenkins pipeline');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'CD', 'Execute deployment');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Git', 'Merge feature branches');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Repo', 'Clean up local env');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Auth', 'Configure SSO');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'RBAC', 'Assign group roles');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Billing', 'Setup Stripe API');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Webhooks', 'Register callbacks');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'SDK', 'Publish client library');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Feedback', 'User review loop');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Assets', 'Compress images');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Locale', 'I18n translations');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'SEO', 'Optimize meta tags');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Cookies', 'Compliance banner');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Legal', 'Terms and Conditions');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Privacy', 'Data protection policy');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'QA', 'Manual verification');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Signoff', 'Approval stage');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Publish', 'Make public');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Launch', 'Go live party');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Postmortem', 'Review results');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Archive', 'Store logs forever');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Update', 'Versioning bump');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Patch', 'Apply hotfixes');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Maintenance', 'Window scheduling');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Capacity', 'Resize clusters');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Network', 'Firewall rules');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Encryption', 'Rotate keys');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Integrity', 'Data checksum check');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Performance', 'Latency profiling');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Throughput', 'Stress testing');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Availability', 'Multi-zone test');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Recovery', 'DR Drill');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Redundancy', 'Backup parity');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Scaling', 'Auto-scale check');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Logging', 'Log aggregation');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Tracing', 'Request correlation');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Dashboards', 'KPI visualization');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'SLI', 'Service indicators');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'SLO', 'Service objectives');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'SLA', 'Agreements compliance');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Support', 'Ticket system');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'DevOps', 'Infrastructure as Code');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Cloud', 'Resource management');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Registry', 'Image store');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Builds', 'CI Pipeline');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Testing', 'Unit test suite');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Coverage', 'Check test report');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Linting', 'Style enforcement');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Static', 'SAST scanner');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Dependency', 'Vulnerability check');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Artifacts', 'Push to bucket');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Deploy', 'Rollout update');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Verify', 'Smoke test');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Rollback', 'Emergency plan');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Canary', 'Test traffic split');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Traffic', 'Shift balancing');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Userbase', 'User engagement');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Retention', 'Churn analysis');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Expansion', 'New markets');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Product', 'Feature Roadmap');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Design', 'UI/UX wireframes');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Research', 'Market data study');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Finance', 'Budget planning');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Board', 'Investor meeting');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Final', 'End of Quarter');