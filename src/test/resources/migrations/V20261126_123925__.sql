DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    fiscal_year INT
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    status VARCHAR(50),
    last_login TIMESTAMP,
    role VARCHAR(50),
    bio TEXT,
    phone_number VARCHAR(20),
    hire_date DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT DEFAULT 1,
    department_id INT REFERENCES departments(id),
    lead_user_id INT REFERENCES users(id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    tags TEXT,
    documentation_url VARCHAR(500)
);
CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    assigned_role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES users(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_finished BOOLEAN DEFAULT FALSE,
    complexity_level INT,
    notes TEXT,
    category VARCHAR(100)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
ALTER TABLE users ADD COLUMN age INT;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE users ADD COLUMN social_security_id VARCHAR(50);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN home_address TEXT;
ALTER TABLE users ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN client_id INT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_score FLOAT;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN actual_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE departments ADD COLUMN regional_code INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN secondary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN capacity_limit INT;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN;
ALTER TABLE project_members ADD COLUMN skill_level INT;
ALTER TABLE project_members ADD COLUMN availability_percent INT;
ALTER TABLE project_members ADD COLUMN direct_report_id INT;
ALTER TABLE project_members ADD COLUMN reporting_line_manager_id INT;
ALTER TABLE project_members ADD COLUMN access_level INT;
ALTER TABLE project_members ADD COLUMN active_project_flag BOOLEAN;
INSERT INTO departments (name, code, budget, fiscal_year) VALUES ('Engineering', 'ENG', 500000.00, 2024);
INSERT INTO departments (name, code, budget, fiscal_year) VALUES ('Marketing', 'MKT', 250000.00, 2024);
INSERT INTO users (username, email, department_id, status) VALUES ('admin_user', 'admin@corp.com', 1, 'active');
INSERT INTO users (username, email, department_id, status) VALUES ('dev_one', 'dev1@corp.com', 1, 'active');
INSERT INTO projects (title, department_id, lead_user_id) VALUES ('System Migration', 1, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (1, 2, 'Refactor Database Schema');
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (1, 2, 'Update Documentation');
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (1, 2, 'Security Audit');
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (1, 2, 'Performance Tuning');
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (1, 2, 'User Acceptance Testing');