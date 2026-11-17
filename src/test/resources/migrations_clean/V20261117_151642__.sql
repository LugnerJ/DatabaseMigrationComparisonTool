DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS editor_user;
CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hashed_password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_auth(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_type VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_auth(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_details TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE editor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_auth TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO editor_user;
GRANT SELECT ON TABLE projects TO editor_user;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS status VARCHAR(50) DEFAULT 'active';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(255);
INSERT INTO users_auth (username, email, hashed_password) VALUES ('admin_root', 'admin@corp.internal', 'iAmAHighlySecure!Password!1');
INSERT INTO projects (project_name, description, budget, owner_id) VALUES ('System Migration', 'Large scale DB migration', 50000.00, 1);
INSERT INTO projects (project_name, description, budget, owner_id) VALUES ('App Refactoring', 'Clean up code base', 25000.00, 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Schema Design', 'completed', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Data Mapping', 'in-progress', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Dependency Update', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Unit Testing', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Final Cleanup', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Integration Test', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'User Acceptance', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Deployment', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Post-Launch Audit', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Documentation', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Resource Scaling', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Cache Optimization', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Security Review', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Log Analysis', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Backups Validation', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Dependency Audit', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Load Testing', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'API Optimization', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Database Refactor', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'UI Cleanup', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Middleware Update', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Memory Check', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Cold Start Test', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Environment Sync', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Config Migration', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Network Config', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Data Sanitization', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Storage Cleanup', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Validation Logic', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Error Log Review', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Performance Baseline', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Service Registry', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Circuit Breaker', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Retry Logic', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Timeout Policy', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Health Checks', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Metrics Collection', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Dashboard Setup', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Alerting System', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Email Notifications', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Slack Integration', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Webhooks Config', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Auth Module', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Session Management', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'JWT Implementation', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Refresh Tokens', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Password Policy', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'SSO Configuration', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Multi-Tenancy', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Data Isolation', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Access Control', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Role Mapping', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Audit Trails', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Compliance Export', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Data Masking', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Encryption Keys', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'SSL Setup', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'CORS Policy', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Rate Limiting', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'IP Whitelisting', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Geo-Fencing', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Browser Compatibility', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Mobile Responsive', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Accessibility Check', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Language Localization', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Timezone Handling', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Currency Support', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Batch Processing', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Queue Management', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Worker Autoscaling', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Event Sourcing', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'CQRS Implementation', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Read Model Sync', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Projection Logic', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Dead Letter Queue', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Monitoring Alerts', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Log Aggregation', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Distributed Tracing', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Tracing Context', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Sampling Rate', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Collector Config', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Span Exporting', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Visualization Tools', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Data Retention', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Archive Strategy', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Storage Tiering', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Cloud Deployment', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'CI/CD Pipeline', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Automated Testing', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Smoke Tests', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Regression Suites', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Performance Tests', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Security Scanning', 'pending', 3);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Static Analysis', 'pending', 1);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (1, 'Dependency Check', 'pending', 2);
INSERT INTO project_tasks (project_id, task_title, status, priority) VALUES (2, 'Container Security', 'pending', 3)