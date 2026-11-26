DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    tags TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    category VARCHAR(100),
    metadata_info TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Legacy Migration', 'Migrate database to PostgreSQL 16', 50000.00, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Schema Creation', 'Define core tables', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'User Auth', 'Implement service_app user', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Data Validation', 'Audit existing structures', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Permissions', 'Finalize GRANT statements', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Index Optimization', 'Analyze query plans', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Logging', 'Implement error logs', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Testing', 'Run integration suite', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Deployment', 'Execute production script', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Monitoring', 'Configure alerts', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Backups', 'Configure S3 sync', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Cleanup', 'Remove old tables', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Docu', 'Write documentation', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Peer Review', 'Submit to team', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Final Approval', 'Sign off', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Maintenance', 'Plan v2', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Security Audit', 'Perform pentest', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Patching', 'Apply latest security patches', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Reporting', 'Send metrics', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Archiving', 'Archive old records', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Optimization', 'Vacuum tables', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Connectivity', 'Configure pooler', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Version Control', 'Update git repo', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'CI/CD Pipeline', 'Integrate migration script', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Containerization', 'Dockerize app', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Orchestration', 'Setup K8s config', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Load Testing', 'Execute siege', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Caching', 'Configure Redis', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Error Handling', 'Implement global catch', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Environment Var', 'Secure keys', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Session Store', 'Manage cookies', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Rate Limiting', 'Setup throttle', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Logging Format', 'Structured JSON logs', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Unit Testing', 'Jest setup', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Integration Tests', 'Supertest setup', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Dependency Update', 'NPM audit fix', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Asset Minify', 'Frontend optimization', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'API Documentation', 'Swagger UI', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Compliance', 'GDPR check', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Internal Portal', 'UI dashboard', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Analytics', 'Event tracking', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Email Templates', 'Sendgrid setup', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Webhooks', 'Async events', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Search Index', 'Elasticsearch init', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Blob Storage', 'S3 buckets', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'CDN Config', 'Cloudfront setup', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Domain Mapping', 'DNS update', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'SSL/TLS', 'Certbot automation', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Feature Flags', 'Launchdarkly', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Performance Monitoring', 'New Relic', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Uptime Monitoring', 'Uptime Robot', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Bug Tracker', 'Jira link', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Knowledge Base', 'Confluence page', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Team Training', 'Workshops', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Code Standards', 'Lint rules', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Git Hook', 'Husky config', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Commit Message', 'Conventional commits', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Branching', 'Gitflow strategy', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Merge Strategy', 'PR guidelines', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Code Review', 'Checklist', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Dependency Graph', 'Visual map', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Architecture', 'Diagrams', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Schema Versioning', 'Flyway/Liquibase', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Data Seeding', 'Mock data', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'ORM Model', 'Class generation', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Query Profiling', 'Explain analyze', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Constraint Audit', 'Foreign keys check', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Index Auditing', 'Unused index drop', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Deadlock Review', 'Transaction flow', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Read/Write Split', 'Pooler config', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Data Migration', 'Sync production', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Post-Migration', 'Verify data integrity', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Smoke Test', 'End to end check', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Rollback Plan', 'Test recovery', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Cutover', 'Launch', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Post-Launch', 'Monitor errors', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Feedback', 'Team survey', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Close Project', 'Archive board', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Celebrate', 'Party', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Post-Mortem', 'Lesson learned', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Final Report', 'Exec summary', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Offboarding', 'Remove access', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Cleanup Env', 'Kill temp instances', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Deprecate v0', 'Kill legacy app', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Audit Log', 'Export events', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Database Dump', 'Final backup', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Cold Storage', 'Move backups', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Key Rotation', 'Refresh secrets', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Policy Update', 'Adjust IAM', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Compliance Check', 'Final signoff', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Technical Debt', 'Backlog pruning', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Feature Request', 'Future scope', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Documentation', 'Update readme', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Version Bump', 'Semver update', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Release Note', 'Generate changelog', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Project Close', 'Close Jira board', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'System Health', 'Baseline check', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Ops Review', 'Capacity plan', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Infrastructure', 'Terraform check', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Network Policy', 'Update firewall', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Auth Policy', 'MFA activation', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Database Config', 'WAL retention', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Cache Strategy', 'Expiry policy', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Session Config', 'Redis persistence', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Image Registry', 'Scan private repo', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Log Aggregator', 'ELK stack check', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Alert Routing', 'PagerDuty', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Dashboarding', 'Grafana update', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Data Privacy', 'Mask PII', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Encryption', 'At rest/transit', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'External API', 'Rate limiting', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Service Mesh', 'Istio rules', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Backup Ver', 'Restore test', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Hotfix Queue', 'Process monitor', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Scaling Rule', 'Auto scale set', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Traffic Split', 'Canary release', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Database Log', 'Query logs on', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Cleanup Log', 'Rotate logs', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Audit Trail', 'Event export', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Access Review', 'User rights audit', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Capacity Review', 'Disk usage check', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Cost Analysis', 'AWS bill check', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Resource Tagging', 'Cost allocation', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Maintenance Window', 'Calendar sync', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Hot Reload', 'Config updates', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Static Content', 'Cloudfront invalidation', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Dependency Scan', 'Snyk run', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'IaC Test', 'Terraform plan', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'K8s Health', 'Cluster check', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Database Tune', 'Index creation', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Cache Purge', 'Manual clear', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'User Support', 'Answer tickets', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Incident Report', 'Update log', 'MEDIUM');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Knowledge Doc', 'Draft draft', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Project Status', 'Notify execs', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Migration OK', 'All good', 'HIGH');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Cleanup Tasks', 'Done', 'LOW');
INSERT INTO project_tasks (project_id, assignee_id, title, description, priority) VALUES (1, 1, 'Finalizing', 'Final exit', 'LOW')