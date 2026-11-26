DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS base_categories;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(100),
    action_description TEXT,
    severity_level INTEGER,
    is_resolved BOOLEAN
);

CREATE TABLE base_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE,
    priority_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    email_address VARCHAR(255),
    full_name VARCHAR(150),
    is_active BOOLEAN DEFAULT TRUE,
    account_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    office_location VARCHAR(150),
    budget_allocation NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(200),
    dept_id INTEGER REFERENCES company_departments(dept_id),
    start_date DATE,
    end_date DATE,
    total_estimated_hours INTEGER
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    task_status VARCHAR(50),
    estimated_cost NUMERIC(12, 2),
    difficulty_rating INTEGER,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT ON audit_logs TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;

INSERT INTO base_categories (category_name, priority_code) VALUES ('Development', 1);
INSERT INTO base_categories (category_name, priority_code) VALUES ('Marketing', 2);
INSERT INTO base_categories (category_name, priority_code) VALUES ('Human Resources', 3);
INSERT INTO base_categories (category_name, priority_code) VALUES ('Operations', 4);
INSERT INTO base_categories (category_name, priority_code) VALUES ('Finance', 5);

INSERT INTO users_profiles (username, email_address, full_name) VALUES ('admin_user', 'admin@company.com', 'System Admin');
INSERT INTO users_profiles (username, email_address, full_name) VALUES ('pm_user', 'pm@company.com', 'Project Manager');
INSERT INTO users_profiles (username, email_address, full_name) VALUES ('dev_user_1', 'dev1@company.com', 'Developer One');
INSERT INTO users_profiles (username, email_address, full_name) VALUES ('dev_user_2', 'dev2@company.com', 'Developer Two');
INSERT INTO users_profiles (username, email_address, full_name) VALUES ('analyst_user', 'analyst@company.com', 'Lead Analyst');

INSERT INTO company_departments (dept_name, office_location, budget_allocation, manager_id) VALUES ('Engineering', 'Floor 1', 500000.00, 1);
INSERT INTO company_departments (dept_name, office_location, budget_allocation, manager_id) VALUES ('Sales', 'Floor 2', 250000.00, 2);

INSERT INTO projects (project_title, dept_id, start_date, end_date, total_estimated_hours) VALUES ('Cloud Migration', 1, '2024-01-01', '2024-12-31', 1200);
INSERT INTO projects (project_title, dept_id, start_date, end_date, total_estimated_hours) VALUES ('Q1 Campaign', 2, '2024-02-01', '2024-04-01', 300);

INSERT INTO project_tasks (project_id, task_name, task_status, estimated_cost, difficulty_rating) VALUES (1, 'Database Schema Setup', 'COMPLETED', 1500.50, 3);
INSERT INTO project_tasks (project_id, task_name, task_status, estimated_cost, difficulty_rating) VALUES (1, 'API Integration', 'IN_PROGRESS', 2500.00, 5);
INSERT INTO project_tasks (project_id, task_name, task_status, estimated_cost, difficulty_rating) VALUES (1, 'Load Testing', 'PENDING', 1200.75, 4);
INSERT INTO project_tasks (project_id, task_name, task_status, estimated_cost, difficulty_rating) VALUES (2, 'Social Media Setup', 'COMPLETED', 500.00, 1);

INSERT INTO audit_logs (event_type, actor_name, action_description, severity_level, is_resolved) VALUES ('LOGIN', 'admin_user', 'System login successful', 1, TRUE);
INSERT INTO audit_logs (event_type, actor_name, action_description, severity_level, is_resolved) VALUES ('INSERT', 'pm_user', 'Created new task: API Integration', 2, TRUE);
INSERT INTO audit_logs (event_type, actor_name, action_description, severity_level, is_resolved) VALUES ('UPDATE', 'pm_user', 'Changed project timeline', 3, FALSE);
INSERT INTO audit_logs (event_type, actor_name, action_description, severity_level, is_resolved) VALUES ('INSERT', 'admin_user', 'Created new department Engineering', 1, TRUE);
INSERT INTO audit_logs (event_type, actor_name, action_description, severity_level, is_resolved) VALUES ('DELETE', 'admin_user', 'Purged old logs', 1, TRUE);

ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'PLANNING';
ALTER TABLE users_profiles ADD COLUMN job_title VARCHAR(100) DEFAULT 'Employee';
ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45) DEFAULT '127.0.0.1'