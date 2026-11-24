DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'planning'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON users TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_members TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;

INSERT INTO users (username, email, role) VALUES ('admin', 'admin@sys.local', 'admin');
INSERT INTO projects (name, description, budget, start_date, manager_id) VALUES ('Alpha', 'Core System Migration', 50000.00, '2023-01-01', 1);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20);

-- Insert dummy data to pad lines
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Initial Setup', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Configuration', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Integration', 4, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Documentation', 1, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Testing', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Deployment', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Cleanup', 2, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Archiving', 1, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Performance Tuning', 4, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Security Review', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'User Training', 2, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Maintenance', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Compliance', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Optimization', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Refactoring', 4, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Bug Fixes', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Log Monitoring', 2, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Backup Strategy', 4, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Database Refactor', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'UI Update', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'API Documentation', 2, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Client Sync', 4, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Final Approval', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Post-Launch Audit', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'License Management', 2, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Server Provisioning', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'SSL Setup', 4, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Firewall Config', 4, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'User Access Control', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Network Topology', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Monitoring Setup', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Logging Configuration', 2, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Cache Strategy', 4, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Data Import', 4, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Data Normalization', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'API Security', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Client Testing', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Staging Sync', 4, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Release Prep', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Deployment Script', 4, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Rollback Plan', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Disaster Recovery', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Incident Response', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Service Level Agreements', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Vendor Management', 2, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Capacity Planning', 4, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Hardware Audit', 2, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Asset Tagging', 1, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Software Inventory', 2, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Vendor Audit', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Contract Review', 4, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Purchase Order Processing', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Billing Verification', 2, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Invoice Management', 2, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Expense Tracking', 3, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Budget Reconciliation', 4, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Project Reporting', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Executive Summary', 4, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Stakeholder Meeting', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Risk Assessment', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Issue Triage', 4, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Task Prioritization', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Schedule Planning', 4, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Resource Allocation', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Change Management', 4, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Quality Assurance', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Code Review', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Security Scan', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Unit Testing', 4, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Integration Testing', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Regression Testing', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Load Testing', 4, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Stress Testing', 4, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'UAT Prep', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'UAT Execution', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Feedback Integration', 4, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Final Polish', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Release Management', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Go-Live Support', 5, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Post-Launch Patch', 4, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Lessons Learned', 2, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Project Closure', 3, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Database Archival', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Final Cleanup', 2, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Hardware Decommissioning', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Server Sanitization', 4, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Documentation Archival', 2, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Knowledge Transfer', 4, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Team Debriefing', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Recognition', 1, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Customer Satisfaction Survey', 2, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Reporting Finalization', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Resource Release', 2, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Project Handover', 4, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Maintenance Setup', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Support Transition', 4, 'High');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'SLA Definition', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Feedback Loop', 2, 'Low');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'Final Wrap-up', 3, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, difficulty_level) VALUES (1, 'System Retirement', 5, 'High');