DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    status VARCHAR(50) DEFAULT 'draft',
    metadata_info TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users(user_id)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app;
GRANT SELECT ON TABLE users TO report_viewer;
GRANT SELECT ON TABLE projects TO report_viewer;
GRANT SELECT ON TABLE project_members TO report_viewer;
GRANT SELECT ON TABLE project_tasks TO report_viewer;
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (owner_id, project_name, budget, status) VALUES (1, 'Alpha', 10000.00, 'active');
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Setup DB', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Refactor', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Migrate', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Test', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Deploy', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Verify', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Cleanup', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Docs', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Review', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Audit', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Release', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Support', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Backlog', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Maintenance', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Optimization', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Security', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Sync', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Logs', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Backup', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Metrics', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Events', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Caching', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Queue', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Workers', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Proxy', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Gateway', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Auth', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Profiles', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Settings', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Notifications', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Dashboard', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Reporting', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Analytics', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Export', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Import', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Integration', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'API', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Webhooks', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'GraphQL', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'WebSocket', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Streaming', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Storage', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'CDN', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'DNS', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'LoadBal', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Scaling', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Compute', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Network', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Firewall', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'VPN', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Compliance', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'GDPR', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Access', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'IAM', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'KeyMgmt', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Secrets', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Certificates', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Rotation', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Encryption', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Hashing', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Salt', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'MFA', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'SSO', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'OAuth', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'OpenID', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'LDAP', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'ActiveDir', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Provisioning', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Deprovisioning', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'AuditLogs', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Monitoring', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Alerting', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Thresholds', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'PagerDuty', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Slack', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Email', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Sms', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Voice', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Push', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Webhooks', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Browser', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Mobile', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Desktop', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Tablet', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Wearable', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'IOT', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Sensors', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Actuators', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Edge', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Fog', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Cloud', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Hybrid', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'MultiCloud', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Private', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Public', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Serverless', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Containers', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Orchestration', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'ServiceMesh', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Kubernetes', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Docker', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Helm', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Terraform', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Ansible', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Chef', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Puppet', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'SaltStack', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'CI', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'CD', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Git', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'SVN', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Mercurial', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Perforce', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'TFS', 1, 1)