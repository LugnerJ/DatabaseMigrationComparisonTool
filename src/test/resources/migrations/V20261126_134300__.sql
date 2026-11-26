DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_audit_logs;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_analyst_user;

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50) UNIQUE,
    headquarters_address TEXT,
    contact_email VARCHAR(255)
);

CREATE TABLE organization_departments (
    dept_id SERIAL PRIMARY KEY,
    org_id INTEGER NOT NULL REFERENCES organizations(org_id),
    dept_name VARCHAR(100) NOT NULL,
    manager_name VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    role_type VARCHAR(20) DEFAULT 'member',
    last_login TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    assigned_role VARCHAR(50),
    join_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    completion_percentage INTEGER DEFAULT 0,
    due_date TIMESTAMP,
    notes TEXT
);

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    user_id INTEGER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    details TEXT
);

GRANT SELECT, INSERT, UPDATE ON organizations TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON organization_departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
GRANT INSERT ON system_audit_logs TO service_app_user;

GRANT SELECT ON organizations TO reporting_analyst_user;
GRANT SELECT ON organization_departments TO reporting_analyst_user;
GRANT SELECT ON user_profiles TO reporting_analyst_user;
GRANT SELECT ON projects TO reporting_analyst_user;
GRANT SELECT ON project_members TO reporting_analyst_user;
GRANT SELECT ON project_tasks TO reporting_analyst_user;

INSERT INTO organizations (name, tax_identifier, headquarters_address) VALUES ('Global Tech Corp', 'TAX-001', '123 Silicon Valley, CA');
INSERT INTO organizations (name, tax_identifier, headquarters_address) VALUES ('Innovate Solutions', 'TAX-002', '456 Business Park, NY');
INSERT INTO organization_departments (org_id, dept_name, budget_allocation) VALUES (1, 'Engineering', 500000.00);
INSERT INTO organization_departments (org_id, dept_name, budget_allocation) VALUES (1, 'Marketing', 250000.00);
INSERT INTO user_profiles (username, email, full_name) VALUES ('admin_user', 'admin@example.com', 'System Admin');
INSERT INTO user_profiles (username, email, full_name) VALUES ('jdoe', 'jdoe@example.com', 'John Doe');
INSERT INTO projects (org_id, title, status, priority) VALUES (1, 'Cloud Migration', 'in-progress', 2);
INSERT INTO projects (org_id, title, status, priority) VALUES (1, 'Mobile App Launch', 'planned', 1);
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_tasks (project_id, assigned_to, task_name, completion_percentage) VALUES (1, 2, 'Setup Database Cluster', 85);
INSERT INTO project_tasks (project_id, assigned_to, task_name, completion_percentage) VALUES (1, 2, 'Configure API Gateway', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, completion_percentage) VALUES (2, 2, 'Design Mockups', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, completion_percentage) VALUES (2, 2, 'Market Research', 90);
INSERT INTO system_audit_logs (event_type, user_id, details) VALUES ('LOGIN', 1, 'Admin user logged in from 127.0.0.1');
INSERT INTO system_audit_logs (event_type, user_id, details) VALUES ('TASK_CREATE', 2, 'Created task for project 1');
INSERT INTO system_audit_logs (event_type, user_id, details) VALUES ('USER_UPDATE', 2, 'Updated bio information');
INSERT INTO system_audit_logs (event_type, user_id, details) VALUES ('PROJECT_ASSIGN', 1, 'Assigned user to project');
INSERT INTO system_audit_logs (event_type, user_id, details) VALUES ('BUDGET_APPROVE', 1, 'Approved engineering budget');
INSERT INTO system_audit_logs (event_type, user_id, details) VALUES ('TASK_COMPLETE', 2, 'Marked task as complete');
INSERT INTO system_audit_logs (event_type, user_id, details) VALUES ('ORG_UPDATE', 1, 'Updated address for Global Tech Corp');
INSERT INTO system_audit_logs (event_type, user_id, details) VALUES ('MEMBER_JOIN', 2, 'Joined project team');
INSERT INTO system_audit_logs (event_type, user_id, details) VALUES ('TASK_DELETE', 1, 'Removed obsolete task');
INSERT INTO system_audit_logs (event_type, user_id, details) VALUES ('PASSWORD_RESET', 2, 'User reset password');
INSERT INTO system_audit_logs (event_type, user_id, details) VALUES ('SYSTEM_HEARTBEAT', NULL, 'Periodic health check');
INSERT INTO system_audit_logs (event_type, user_id, details) VALUES ('DATA_EXPORT', 1, 'Reports generated');