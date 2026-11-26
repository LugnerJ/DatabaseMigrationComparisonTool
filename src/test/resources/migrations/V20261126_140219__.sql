DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS service_app_user;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES application_users(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES application_users(user_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;

INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO application_users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
INSERT INTO projects (owner_id, project_name, budget) VALUES (1, 'Alpha Migration', 50000.00);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Schema Setup', 10);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Import', 8);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Security Audit', 9);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Load Testing', 7);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Documentation', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'CI/CD Pipeline', 6);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Unit Testing', 9);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Integration Testing', 8);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Performance Tuning', 7);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Monitoring Setup', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Backup Strategy', 10);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'DR Planning', 8);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Management', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Role Definition', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Log Rotation', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Schema Normalization', 9);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Query Optimization', 8);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Index Management', 7);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'View Cleanup', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Audit Log Implementation', 6);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Compliance Check', 10);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Network Isolation', 9);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Encryption at Rest', 10);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'TLS Configuration', 9);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Firewall Rules', 8);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'API Endpoint Setup', 7);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cache Strategy', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Error Handling', 6);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Retry Logic', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Timeout Management', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Pagination Logic', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Search Implementation', 6);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Report Generation', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Export Functionality', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Import Validation', 7);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Transformation', 8);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cleanup Scripts', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Version Control', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Deployment Script', 7);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Rollback Plan', 9);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Post-Deployment Test', 8);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Smoke Test', 9);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Regression Test', 8);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'End-to-End Test', 9);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Acceptance', 7);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Final Sign-off', 10);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Project Closure', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Feedback Loop', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Lessons Learned', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Archiving Data', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Decommission Legacy', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Knowledge Transfer', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Vendor Coordination', 6);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Budget Reconciliation', 7);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Resource Release', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Stakeholder Update', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Post-Mortem Review', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Client Acceptance', 9);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Handover Documentation', 6);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Support Transition', 7);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Maintenance Plan', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Patching Policy', 6);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Capacity Planning', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Growth Strategy', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Architecture Review', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Code Refactoring', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Dependency Update', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Security Hardening', 8);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Performance Monitoring', 6);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Logging Setup', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Alerting Config', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Incident Response', 7);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Uptime Tracking', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Availability Report', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Security Dashboard', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Access Control Review', 7);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Audit Trail Analysis', 6);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Vulnerability Scanning', 8);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Patch Management', 7);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Threat Modeling', 6);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Privacy Assessment', 9);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Retention Policy', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Governance Framework', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Standard Operating Procedure', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Training Material', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Knowledge Base Update', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'FAQ Creation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Feedback Analysis', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Survey Distribution', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Result Compilation', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Executive Summary', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Final Presentation', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Project Celebration', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Resource Reassignment', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'System Shutdown', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Environment Teardown', 2);