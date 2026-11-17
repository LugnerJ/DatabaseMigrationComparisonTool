DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INTEGER DEFAULT 0
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'planned',
    deadline DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT developer_role TO junior_dev;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Design', 'Building B', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1);

INSERT INTO projects (title, status, deadline, manager_id) VALUES ('Alpha System', 'active', '2025-12-31', 1);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) 
VALUES (1, 'Initialize Database', 2, '2024-10-01 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) 
VALUES (1, 'Setup API', 2, '2024-10-15 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) 
VALUES (1, 'Frontend UI', 2, '2024-11-01 17:00:00+00');

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');

UPDATE employees SET performance_score = 95 WHERE id = 1;
UPDATE projects SET priority = 10 WHERE id = 1;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Optimize Queries', 2, '2024-12-01 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Security Review', 1, '2024-12-15 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Final Testing', 2, '2024-12-20 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Deploy to Prod', 1, '2024-12-30 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Post Mortem', 1, '2025-01-05 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Client Demo', 1, '2025-01-10 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Documentation', 2, '2025-01-15 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Backup', 2, '2025-01-20 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'License Audit', 1, '2025-01-25 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Budget Report', 1, '2025-01-28 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'User Training', 2, '2025-01-30 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Cleanup', 2, '2025-02-01 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Archive', 1, '2025-02-05 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Sign off', 1, '2025-02-10 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Release Note', 2, '2025-02-12 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Email Update', 2, '2025-02-14 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Patch Check', 2, '2025-02-16 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Cache Flush', 2, '2025-02-18 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Log Rotation', 2, '2025-02-20 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'System Monitor', 2, '2025-02-22 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Hardware Audit', 1, '2025-02-24 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Storage Check', 1, '2025-02-26 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Network Sync', 2, '2025-02-28 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Power Test', 2, '2025-03-01 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Failover Check', 1, '2025-03-03 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Latency Test', 2, '2025-03-05 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Throughput Map', 2, '2025-03-07 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Capacity Review', 1, '2025-03-09 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Vendor Sync', 1, '2025-03-11 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'API Documentation', 2, '2025-03-13 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'CSS cleanup', 2, '2025-03-15 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'JS Minification', 2, '2025-03-17 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Asset Compression', 2, '2025-03-19 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Unit Test Coverage', 2, '2025-03-21 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Integration Suite', 2, '2025-03-23 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Stress Test', 2, '2025-03-25 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Regression Cycle', 2, '2025-03-27 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Code Review', 1, '2025-03-29 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Security Scan', 1, '2025-03-31 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Accessibility Check', 2, '2025-04-02 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Mobile Responsive Check', 2, '2025-04-04 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'SEO Meta Tags', 2, '2025-04-06 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Analytics Setup', 1, '2025-04-08 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Tag Manager', 1, '2025-04-10 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Cookie Policy', 1, '2025-04-12 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'GDPR Compliance', 1, '2025-04-14 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Privacy Page', 1, '2025-04-16 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Terms Page', 1, '2025-04-18 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Footer Update', 2, '2025-04-20 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Favicon Update', 2, '2025-04-22 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Manifest File', 2, '2025-04-24 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Service Worker', 2, '2025-04-26 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Offline Mode', 2, '2025-04-28 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Push Notification', 2, '2025-04-30 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Sync Engine', 2, '2025-05-02 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Error Handling', 2, '2025-05-04 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Logging Service', 2, '2025-05-06 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Telemetry', 1, '2025-05-08 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Dashboard', 1, '2025-05-10 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'User Roles', 1, '2025-05-12 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Access Control', 1, '2025-05-14 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'SSO Integration', 1, '2025-05-16 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'OAuth Handler', 2, '2025-05-18 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'JWT Manager', 2, '2025-05-20 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Token Refresh', 2, '2025-05-22 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Logout Logic', 2, '2025-05-24 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Session Store', 2, '2025-05-26 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Password Reset', 2, '2025-05-28 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Email Template', 2, '2025-05-30 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'SMTP Config', 1, '2025-06-01 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'DKIM Setup', 1, '2025-06-03 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'SPF Record', 1, '2025-06-05 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'DMARC Policy', 1, '2025-06-07 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Bounce Handle', 2, '2025-06-09 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Unsubscribe Flow', 2, '2025-06-11 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Marketing Sync', 1, '2025-06-13 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'CRM Hook', 2, '2025-06-15 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Webhooks', 2, '2025-06-17 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'API Gate', 1, '2025-06-19 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Rate Limiter', 1, '2025-06-21 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Cache Layer', 2, '2025-06-23 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Redis Setup', 2, '2025-06-25 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Cluster Config', 1, '2025-06-27 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Load Balancer', 1, '2025-06-29 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Auto Scale', 1, '2025-07-01 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Health Check', 2, '2025-07-03 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Alerting', 1, '2025-07-05 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Incident Response', 1, '2025-07-07 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'On Call Schedule', 1, '2025-07-09 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Slack Alerts', 2, '2025-07-11 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'SMS Alerts', 2, '2025-07-13 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Email Alerts', 2, '2025-07-15 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Escalation', 1, '2025-07-17 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Wiki Update', 2, '2025-07-19 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Jira Sync', 2, '2025-07-21 17:00:00+00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date) VALUES (1, 'Final Review', 1, '2025-07-23 17:00:00+00');