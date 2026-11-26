DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS editor_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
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
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_message TEXT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    severity_level VARCHAR(20)
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER editor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO editor_user;
INSERT INTO users (username, email, account_balance) VALUES ('admin_root', 'admin@sys.local', 1000.00);
INSERT INTO projects (project_name, owner_id, start_date, budget) VALUES ('System Migration', 1, '2023-01-01', 50000.00);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Schema Creation', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Import', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Setup', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Permission Review', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Logging Implementation', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Optimization', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Security Audit', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Backup Strategy', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Performance Test', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Integration Test', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'UI Component Update', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Documentation', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Final Cleanup', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Deployment', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Training', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Support Setup', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'API Gateway Config', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Load Balancer Config', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cache Setup', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'CDN Setup', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Monitor Config', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Alerting Config', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Log Rotation', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Indexing', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Query Profiling', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Connection Pooling', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Secret Management', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'SSL Renewal Automation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Firewall Rules', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Incident Response Plan', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Disaster Recovery Drill', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'SLA Definition', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cost Analysis', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Budget Forecasting', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Resource Provisioning', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cloud Networking', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Kubernetes Setup', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Helm Chart Creation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'CI/CD Pipeline', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Artifact Repository', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Registry Access', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Code Signing', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Dependency Scanning', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Static Analysis', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Dynamic Analysis', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'License Compliance', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Audit Trail', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Compliance Reporting', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Provisioning', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Role Mapping', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Session Management', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Auth Token Refresh', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'OIDC Config', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Saml Integration', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Email Template Update', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Push Notification Test', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'SMS Gateway Setup', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'In-App Message logic', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Analytics Integration', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Warehouse Sync', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'BI Dashboard', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Feedback Collection', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'NPS Survey', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Feature Flag Toggle', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Blue-Green Deployment', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Canary Release', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Rollback Strategy', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Hotfix Procedure', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Incident Post-Mortem', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Knowledge Base Update', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'API Documentation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Contract Testing', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'E2E Test Suite', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Unit Test Coverage', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Integration Coverage', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Code Review Process', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Pair Programming', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Sprint Planning', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Daily Standup', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Retrospective', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Backlog Grooming', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Stakeholder Sync', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Release Planning', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Capacity Planning', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Hardware Audit', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Software License Review', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Vendor Management', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Access Control Review', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Log Retention Policy', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Retention Policy', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Privacy Policy Update', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cookie Consent', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'GDPR Compliance', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'CCPA Compliance', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Accessibility Audit', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'SEO Optimization', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Performance Budget', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Asset Compression', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Browser Compatibility', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Legacy Support', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Future Roadmap', 4);
INSERT INTO project_logs (project_id, log_message, severity_level) VALUES (1, 'Migration started successfully', 'INFO');
INSERT INTO project_logs (project_id, log_message, severity_level) VALUES (1, 'Database connection established', 'INFO');
INSERT INTO project_logs (project_id, log_message, severity_level) VALUES (1, 'Tables created successfully', 'INFO');
INSERT INTO project_logs (project_id, log_message, severity_level) VALUES (1, 'Users created successfully', 'INFO');
INSERT INTO project_logs (project_id, log_message, severity_level) VALUES (1, 'Permissions assigned', 'INFO');
INSERT INTO project_logs (project_id, log_message, severity_level) VALUES (1, 'Data insertion complete', 'INFO');
INSERT INTO project_logs (project_id, log_message, severity_level) VALUES (1, 'Audit log initiated', 'INFO');
INSERT INTO project_logs (project_id, log_message, severity_level) VALUES (1, 'System ready for testing', 'INFO');
INSERT INTO project_logs (project_id, log_message, severity_level) VALUES (1, 'Backup routine scheduled', 'INFO');
INSERT INTO project_logs (project_id, log_message, severity_level) VALUES (1, 'Monitoring agent started', 'INFO');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_logs ADD COLUMN user_id INTEGER REFERENCES users(user_id)