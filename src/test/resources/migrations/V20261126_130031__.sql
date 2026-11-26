DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL UNIQUE,
    budget NUMERIC(15, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    task_name TEXT NOT NULL,
    priority INT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
INSERT INTO departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (dept_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO users (username, email) VALUES ('admin', 'admin@company.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@company.com');
INSERT INTO projects (dept_id, title, status) VALUES (1, 'Database Migration', 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Clean Data', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Schema Creation', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Roles', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Permissions', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Validation', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Documentation', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Monitoring', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Deployment', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Testing', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Optimization', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Backup', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Security Audit', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cleanup', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Final Review', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Release', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Post-Mortem', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Feature Addition', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Performance Tuning', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Index Creation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'View Definition', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Trigger Setup', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Constraint Review', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Table Normalization', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Import', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Logging Setup', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Caching Logic', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Session Management', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Authentication', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Authorization', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Email Integration', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'API Documentation', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Webhook Setup', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Error Handling', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Rate Limiting', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Audit Trails', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'System Health', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Infrastructure', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Capacity Planning', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Service Mesh', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Secret Management', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Network Security', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Backup Rotation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Log Rotation', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Sharding', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Load Balancing', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Traffic Shaping', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Request Tracing', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Metrics Collection', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Dashboard Setup', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Alert Rules', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'SLA Definition', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Incident Response', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Disaster Recovery', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Business Continuity', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Regulatory Compliance', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Retention', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Anonymization', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Sovereignty', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Encryption at Rest', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Transit Security', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cert Rotation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Token Management', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Scope Definition', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Requirement Analysis', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Gap Analysis', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Stakeholder Sync', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Budget Review', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Resource Planning', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Risk Assessment', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Issue Triage', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Bug Tracking', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Code Review', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'CI/CD Pipeline', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Static Analysis', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Dynamic Analysis', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Unit Tests', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Integration Tests', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'E2E Tests', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Load Testing', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Stress Testing', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Penetration Tests', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Sanity Check', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'UAT', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Production Rollout', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Rollback Plan', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Canary Release', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Blue-Green Deployment', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Feature Flags', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'A/B Testing', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Feedback', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Analytics Setup', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'KPI Definition', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Report Automation', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Warehousing', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'ETL Processes', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Marts', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Normalization Logic', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'De-duplication', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Validation', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Archival Policy', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Disposal', 5)