DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_logs;
DROP TABLE IF EXISTS system_audits;
DROP USER IF EXISTS service_account_manager;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    joined_date DATE,
    is_admin BOOLEAN DEFAULT FALSE,
    security_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name TEXT,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_title VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE organization_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    target_table VARCHAR(100),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE system_audits (
    audit_id SERIAL PRIMARY KEY,
    actor_user VARCHAR(100),
    action_performed TEXT,
    affected_row_id INTEGER,
    severity_score INTEGER
);

CREATE USER service_account_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_account_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO service_account_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_account_manager;
GRANT SELECT, INSERT ON organization_logs TO service_account_manager;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

INSERT INTO departments (name, code, manager_name, budget_limit) VALUES ('Engineering', 'ENG-001', 'Alice Smith', 500000.00);
INSERT INTO departments (name, code, manager_name, budget_limit) VALUES ('Marketing', 'MKT-001', 'Bob Jones', 250000.00);
INSERT INTO departments (name, code, manager_name, budget_limit) VALUES ('Sales', 'SAL-001', 'Charlie Brown', 300000.00);
INSERT INTO departments (name, code, manager_name, budget_limit) VALUES ('Human Resources', 'HR-001', 'Diana Prince', 150000.00);
INSERT INTO departments (name, code, manager_name, budget_limit) VALUES ('Finance', 'FIN-001', 'Edward Norton', 400000.00);

ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN internal_reference_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE system_audits ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_audits ADD COLUMN machine_name VARCHAR(100);
ALTER TABLE organization_logs ADD COLUMN transaction_id INTEGER;

INSERT INTO projects (dept_id, name, status, priority_level, description, complexity_score) VALUES (1, 'Cloud Migration', 'IN_PROGRESS', 1, 'Migrate servers to cloud', 8);
INSERT INTO projects (dept_id, name, status, priority_level, description, complexity_score) VALUES (2, 'Brand Refresh', 'PLANNED', 2, 'Update company logos', 5);
INSERT INTO projects (dept_id, name, status, priority_level, description, complexity_score) VALUES (3, 'Lead Gen', 'ACTIVE', 1, 'Increase sales leads', 7);
INSERT INTO projects (dept_id, name, status, priority_level, description, complexity_score) VALUES (1, 'API Refactoring', 'ACTIVE', 3, 'Clean up old endpoints', 9);
INSERT INTO projects (dept_id, name, status, priority_level, description, complexity_score) VALUES (5, 'Q4 Reporting', 'PENDING', 2, 'Finalize yearly audits', 6);

INSERT INTO user_profiles (username, email, dept_id, joined_date, security_level) VALUES ('dev_user1', 'dev1@company.com', 1, '2023-01-10', 3);
INSERT INTO user_profiles (username, email, dept_id, joined_date, security_level) VALUES ('mkt_user1', 'mkt1@company.com', 2, '2023-02-15', 2);
INSERT INTO user_profiles (username, email, dept_id, joined_date, security_level) VALUES ('sales_user1', 'sales1@company.com', 3, '2023-03-20', 2);
INSERT INTO user_profiles (username, email, dept_id, joined_date, security_level) VALUES ('hr_user1', 'hr1@company.com', 4, '2023-04-05', 1);
INSERT INTO user_profiles (username, email, dept_id, joined_date, security_level) VALUES ('fin_user1', 'fin1@company.com', 5, '2023-05-12', 4);

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Setup VPC', 1, 10);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Data Backup', 1, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Design Mockups', 2, 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (3, 'Contact Clients', 3, 15);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (4, 'Unit Tests', 1, 40);

INSERT INTO system_audits (actor_user, action_performed, affected_row_id, severity_score, ip_address) VALUES ('admin', 'LOGIN', 1, 1, '192.168.1.1');
INSERT INTO system_audits (actor_user, action_performed, affected_row_id, severity_score, ip_address) VALUES ('admin', 'CREATE_USER', 2, 2, '192.168.1.1');
INSERT INTO system_audits (actor_user, action_performed, affected_row_id, severity_score, ip_address) VALUES ('system', 'AUTO_BACKUP', 0, 1, '127.0.0.1');
INSERT INTO system_audits (actor_user, action_performed, affected_row_id, severity_score, ip_address) VALUES ('dev_user1', 'UPDATE_TASK', 5, 2, '192.168.1.50');
INSERT INTO system_audits (actor_user, action_performed, affected_row_id, severity_score, ip_address) VALUES ('fin_user1', 'VIEW_REPORTS', 10, 1, '192.168.1.100');

INSERT INTO organization_logs (event_type, target_table, details) VALUES ('INSERT', 'projects', 'New project initialized');
INSERT INTO organization_logs (event_type, target_table, details) VALUES ('UPDATE', 'project_tasks', 'Task status changed to complete');
INSERT INTO organization_logs (event_type, target_table, details) VALUES ('INSERT', 'user_profiles', 'New employee onboarding');
INSERT INTO organization_logs (event_type, target_table, details) VALUES ('DELETE', 'project_tasks', 'Old archive record removed');
INSERT INTO organization_logs (event_type, target_table, details) VALUES ('UPDATE', 'departments', 'Budget allocation modified');