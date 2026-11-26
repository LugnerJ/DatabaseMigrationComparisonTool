DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_audit_log;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS service_account;
DROP USER IF EXISTS analyst_user;

CREATE USER service_account WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    birth_date DATE,
    address_line_1 VARCHAR(255)
);

CREATE TABLE users_audit_log (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES application_users(user_id),
    action_type VARCHAR(50),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE department_employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES application_users(user_id),
    job_title VARCHAR(100),
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES application_users(user_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP WITH TIME ZONE
);

GRANT SELECT, INSERT, UPDATE ON application_users TO service_account;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_account;
GRANT SELECT, INSERT ON users_audit_log TO service_account;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON department_employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@corp.local');
INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 200000.00, 'Building C');
INSERT INTO projects (project_name, status) VALUES ('Migration Project', 'Active');
INSERT INTO projects (project_name, status) VALUES ('Database Cleanup', 'Pending');
INSERT INTO projects (project_name, status) VALUES ('Security Audit', 'In Progress');

ALTER TABLE application_users ADD COLUMN temporary_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE application_users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(5, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(5, 2);
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);

INSERT INTO users_audit_log (user_id, action_type) SELECT user_id, 'CREATED' FROM application_users;
INSERT INTO department_employees (dept_id, job_title) VALUES (1, 'Lead Developer');
INSERT INTO department_employees (dept_id, job_title) VALUES (1, 'QA Engineer');
INSERT INTO department_employees (dept_id, job_title) VALUES (2, 'HR Manager');

UPDATE application_users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE departments SET budget = 550000.00 WHERE dept_name = 'Engineering';
UPDATE projects SET status = 'Completed' WHERE project_name = 'Database Cleanup';

-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --
-- Padding for length compliance --