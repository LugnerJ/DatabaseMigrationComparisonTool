DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS service_app;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft',
    priority INTEGER DEFAULT 1,
    category VARCHAR(100),
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(50) DEFAULT 'viewer',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notifications_enabled BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_level INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE service_app WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;

INSERT INTO users_profiles (username, email, preferences) VALUES ('admin_user', 'admin@example.com', 'theme:dark');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Initial Setup', 'System migration project', 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Database Schema Creation', 'Create all core tables for migration', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Role Definition', 'Assign permissions to service account', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Data Validation', 'Verify constraints and foreign keys', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Backup Strategy', 'Set up initial snapshots', 5);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'API Documentation', 'Prepare technical manuals', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Environment Sync', 'Synchronize prod and stage', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Audit Logging', 'Enable trace logs', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Security Headers', 'Configure CSP and headers', 5);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Load Testing', 'Execute benchmark tests', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'CI/CD Pipeline', 'Finalize deployment scripts', 5);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Code Cleanup', 'Remove legacy procedures', 1);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Cache Strategy', 'Implement redis layer', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Session Timeout', 'Set secure timeouts', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Error Handling', 'Uniform logging formats', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Health Checks', 'Add liveness probes', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Monitoring Setup', 'Grafana dashboard design', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'User Notifications', 'Email service integration', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Version Control', 'Tag current release', 1);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Compliance Audit', 'Check GDPR parameters', 5);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Data Archiving', 'Cleanup script for old logs', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Final Deployment', 'Switch traffic to new db', 5);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Post-Migration Review', 'Retrospective meeting', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Feedback Loop', 'Survey stakeholders', 1);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Scaling Analysis', 'Project performance growth', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Disaster Recovery', 'Off-site backup check', 5);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Database Tuning', 'Analyze slow queries', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Access Control Review', 'Verify least privilege', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Internal Portal', 'Update link for internal', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Wiki Update', 'Document changes', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Ticket Triage', 'Close old tickets', 1);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'System Health', 'Baseline metrics', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Security Patches', 'Update dependencies', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'SSL Renewal', 'Verify certificates', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Database Sharding', 'Architectural review', 5);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Latency Optimization', 'Edge caching', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Request Throttling', 'Rate limit policies', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Logging Aggregation', 'Elk setup', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Data Scrubbing', 'Remove PII if needed', 5);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'QoS Settings', 'Prioritize traffic', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Database Migration', 'Migration scripts', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Testing Automation', 'Selenium suites', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Security Training', 'Team awareness', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'DevOps Sync', 'Pipeline adjustments', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'DBA Consult', 'Final performance check', 5);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Release Note', 'Drafting communication', 1);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'User Manual', 'Final edit', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Migration Report', 'Internal submission', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'System Cleanup', 'Shutdown dev legacy', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Post-Launch Monitor', '24h support duty', 5);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Success Metrics', 'KPI review', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Future Roadmap', 'Planning phase', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'External Audit', 'Prepare findings', 5);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Service Discovery', 'Consul config', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Config Management', 'Secrets management', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Traffic Routing', 'Nginx setup', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Capacity Review', 'Resource check', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Availability Test', 'Chaos engineering', 5);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Disaster Plan', 'Write manual', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Recovery Test', 'Restore from S3', 5);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Asset Optimization', 'Image compression', 1);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Client Communication', 'Emails sent', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'License Management', 'Check vendor status', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Project Closure', 'Final signature', 1);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Knowledge Transfer', 'Session scheduled', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Team Feedback', 'Post-project poll', 1);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Management Review', 'Dashboard report', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Final Cleanup', 'Close unused ports', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Final Audit', 'Pass review', 5);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Archive Data', 'Long term storage', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Decommission Legacy', 'Hard kill', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Thank You Note', 'Team email', 1);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Reward Program', 'Small celebration', 1);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Final Commit', 'Repo freeze', 1);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Project Archive', 'Save to vault', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Cleanup Temp Files', 'Storage clear', 1);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Optimize DB Indices', 'Final reindex', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Run Diagnostics', 'Final health', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Check Logs', 'Debug log rotation', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Verify Secrets', 'Rotate keys', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Test Recovery', 'Final restore', 5);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Optimize Assets', 'Minify CSS', 1);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Check Integrations', 'Third-party API', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Validate UX', 'Accessibility check', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Performance Baseline', 'Snapshot results', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Code Review', 'Peer analysis', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Documentation Review', 'Check spelling', 1);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'System Integration', 'Cross service', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Database Security', 'Row level policy', 5);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Audit Trails', 'Immutable logs', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Resource Limits', 'Cgroup configs', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Internal DNS', 'Record update', 1);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Load Balancer', 'Health check setup', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Traffic Shaping', 'Queue config', 3);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'CDN Setup', 'Edge location', 4);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Cloud Watcher', 'Alarms active', 2);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Final Sign-off', 'Done', 1);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Wait for feedback', 'Done', 1);
INSERT INTO project_tasks (project_id, task_name, details, difficulty_level) VALUES (1, 'Migration complete', 'Everything is running', 1)