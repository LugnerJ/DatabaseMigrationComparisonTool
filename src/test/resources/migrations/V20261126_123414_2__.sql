DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS analyst_user;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER,
    due_date DATE,
    completed_by INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2500000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1000000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 3000000.00, 'Boston');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 1500000.00, 'Seattle');

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO users (username, email) VALUES ('dev_lead', 'lead@corp.com');
INSERT INTO users (username, email) VALUES ('mkt_specialist', 'mkt@corp.com');
INSERT INTO users (username, email) VALUES ('hr_admin', 'hr@corp.com');
INSERT INTO users (username, email) VALUES ('finance_lead', 'fin@corp.com');

INSERT INTO employee_profiles (user_id, department_id, first_name, last_name, salary, job_title) VALUES (1, 1, 'John', 'Doe', 120000, 'Admin');
INSERT INTO employee_profiles (user_id, department_id, first_name, last_name, salary, job_title) VALUES (2, 1, 'Jane', 'Smith', 110000, 'Developer');
INSERT INTO employee_profiles (user_id, department_id, first_name, last_name, salary, job_title) VALUES (3, 2, 'Alice', 'Brown', 95000, 'Marketer');
INSERT INTO employee_profiles (user_id, department_id, first_name, last_name, salary, job_title) VALUES (4, 3, 'Bob', 'White', 85000, 'HR Manager');
INSERT INTO employee_profiles (user_id, department_id, first_name, last_name, salary, job_title) VALUES (5, 4, 'Charlie', 'Black', 105000, 'Accountant');

INSERT INTO projects (name, description, status, owner_id) VALUES ('Alpha', 'Project A', 'Active', 2);
INSERT INTO projects (name, description, status, owner_id) VALUES ('Beta', 'Project B', 'In Progress', 3);
INSERT INTO projects (name, description, status, owner_id) VALUES ('Gamma', 'Project C', 'Pending', 5);

INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initial Design', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Database Schema', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Campaign Setup', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Budget Audit', 3);

ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 10;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE users ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN office_address TEXT;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mfa_secret VARCHAR(255);