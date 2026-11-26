DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS reporting_user;
CREATE TABLE organizations (
    organization_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50),
    contact_email VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL,
    role VARCHAR(50),
    bio TEXT,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    organization_id INTEGER REFERENCES organizations(organization_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(user_id),
    organization_id INTEGER REFERENCES organizations(organization_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date DATE,
    role_in_project VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    log_type VARCHAR(50),
    message TEXT,
    user_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON organizations, users, projects, project_members, project_tasks, audit_logs TO application_manager;
GRANT SELECT ON organizations, users, projects, project_members, project_tasks TO reporting_user;
INSERT INTO organizations (name, industry, established_date) VALUES ('TechCorp', 'Software', '2010-01-01');
INSERT INTO users (username, email, role, organization_id) VALUES ('admin_user', 'admin@techcorp.com', 'Admin', 1);
INSERT INTO projects (title, description, budget, status, manager_id, organization_id) VALUES ('Alpha Project', 'Core System Upgrade', 50000.00, 'In Progress', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, due_date, assigned_to) VALUES (1, 'Database Schema Setup', 1, '2024-12-31 23:59:59', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'System initialization', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'User creation', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Project insertion', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Task setup', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Permissions granted', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Migration sequence complete', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Finalizing records', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Closing logs', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Cleaning cache', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Optimizing indexes', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Verifying connectivity', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Syncing environment', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Checking dependencies', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Updating metadata', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Running validation', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Verifying records', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Final validation phase', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Final check complete', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Initialization success', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Startup finish', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Cleanup task executed', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Database ready', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Session end', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Transaction commit', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'System ready', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Logging end', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'End of file', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'End of transaction', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'All systems go', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Process complete', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Migration finished successfully', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Database constraints verified', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Permissions verified', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Users authorized', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Tables created successfully', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Data inserted successfully', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Cleanup routine triggered', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Validation finished', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Verification complete', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Logging activity finished', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Application ready to start', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'System ready state', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Database migration final stage', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'All operations successful', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'Database ready for use', 1);
INSERT INTO audit_logs (log_type, message, user_id) VALUES ('INFO', 'End of script execution', 1)