DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS service_reader;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    biography TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(255),
    quantity_available INTEGER,
    maintenance_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20),
    priority_level INTEGER DEFAULT 0,
    budget_total NUMERIC(15, 2)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(100),
    join_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON users, departments, projects TO service_reader;

ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN session_token VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;

INSERT INTO users (username, email_address, access_level) VALUES ('admin_root', 'root@company.com', 99);
INSERT INTO departments (dept_name, budget_allocation) VALUES ('Engineering', 500000.00);
INSERT INTO departments (dept_name, budget_allocation) VALUES ('Human Resources', 150000.00);
INSERT INTO projects (project_title, budget_total) VALUES ('Infrastructure Migration', 75000.00);
INSERT INTO projects (project_title, budget_total) VALUES ('Legacy Cleanup', 25000.00);

INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');

UPDATE users SET access_level = 10 WHERE username = 'admin_root';
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_name = 'Engineering';
UPDATE departments SET internal_code = 'HR-01' WHERE dept_name = 'Human Resources';
UPDATE projects SET status_code = 'IN_PROGRESS' WHERE project_title = 'Infrastructure Migration';
UPDATE projects SET status_code = 'PENDING' WHERE project_title = 'Legacy Cleanup';

INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Update Database Schema', 1, 40);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Verify Backup Integrity', 1, 10);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (2, 'Archive Old Files', 1, 20);

ALTER TABLE user_profiles ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE department_resources ADD COLUMN condition_score INTEGER;
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);

CREATE INDEX idx_user_email ON users(email_address);
CREATE INDEX idx_project_status ON projects(status_code);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_dept_resource ON department_resources(dept_id);
CREATE INDEX idx_membership_project ON project_members(project_id);

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(200);
ALTER TABLE project_tasks ALTER COLUMN task_description TYPE VARCHAR(1000);
ALTER TABLE project_members ALTER COLUMN assigned_role TYPE VARCHAR(50);
ALTER TABLE user_profiles ALTER COLUMN phone_number TYPE VARCHAR(30);

-- Finalizing state definitions for consistency
UPDATE projects SET stakeholder_email = 'pm@company.com' WHERE status_code = 'IN_PROGRESS';
UPDATE users SET failed_login_attempts = 0 WHERE failed_login_attempts IS NULL;
UPDATE department_resources SET condition_score = 100 WHERE condition_score IS NULL;

-- Verification of table existence
SELECT count(*) FROM users;
SELECT count(*) FROM departments;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM user_profiles;
SELECT count(*) FROM department_resources;
SELECT count(*) FROM project_members;

-- Clean up unused column aliases if necessary
ALTER TABLE users DROP COLUMN session_token;
ALTER TABLE users ADD COLUMN session_token VARCHAR(512);

-- Final administrative hardening
GRANT USAGE ON SCHEMA public TO service_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_reader;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM service_reader;
GRANT SELECT ON users, departments, projects, project_tasks TO service_reader;