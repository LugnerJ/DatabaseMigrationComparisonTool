DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS project_manager;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    bio TEXT,
    skills TEXT[],
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    hours_allocated INTEGER,
    assignment_date DATE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(10),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_context VARCHAR(100)
);
CREATE ROLE analyst_role;
CREATE ROLE project_manager;
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks TO project_manager;
GRANT analyst_role TO reporting_user;
INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (dept_name, budget, location) VALUES ('Operations', 350000.00, 'Building D');
INSERT INTO departments (dept_name, budget, location) VALUES ('Research', 600000.00, 'Building E');
INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_hr', 'bob@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('charlie_mkt', 'charlie@company.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('dave_ops', 'dave@company.com', 4);
INSERT INTO users (username, email, department_id) VALUES ('eve_res', 'eve@company.com', 5);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Alpha', '2023-01-01', 'Active', 1);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Beta', '2023-02-01', 'Planning', 1);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Gamma', '2023-03-01', 'Active', 3);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Delta', '2023-04-01', 'Suspended', 4);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Epsilon', '2023-05-01', 'Active', 5);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Initial Setup', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Database Schema', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (2, 'Design Docs', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (3, 'Market Research', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (5, 'Simulation Tests', 2);
INSERT INTO project_assignments (user_id, task_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (user_id, task_id, hours_allocated) VALUES (1, 2, 80);
INSERT INTO project_assignments (user_id, task_id, hours_allocated) VALUES (3, 4, 20);
INSERT INTO project_assignments (user_id, task_id, hours_allocated) VALUES (5, 5, 120);
INSERT INTO project_assignments (user_id, task_id, hours_allocated) VALUES (4, 3, 10);
INSERT INTO audit_logs (table_name, operation_type, user_context) VALUES ('users', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, user_context) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, user_context) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, user_context) VALUES ('project_assignments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, user_context) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO user_profiles (user_id, bio, skills) VALUES (1, 'Backend Developer', ARRAY['PostgreSQL', 'Java', 'Python']);
INSERT INTO user_profiles (user_id, bio, skills) VALUES (2, 'HR Specialist', ARRAY['Communication', 'Recruitment']);
INSERT INTO user_profiles (user_id, bio, skills) VALUES (3, 'Digital Marketer', ARRAY['SEO', 'Analytics']);
INSERT INTO user_profiles (user_id, bio, skills) VALUES (4, 'Ops Lead', ARRAY['Logistics', 'Procurement']);
INSERT INTO user_profiles (user_id, bio, skills) VALUES (5, 'Research Scientist', ARRAY['Data Science', 'Statistics']);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assigned_by INTEGER;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN;
ALTER TABLE users ALTER COLUMN email TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 0;
ALTER TABLE user_profiles ALTER COLUMN bio TYPE VARCHAR(1000);
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE users ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(500);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN request_origin VARCHAR(50);
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN quality_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20)