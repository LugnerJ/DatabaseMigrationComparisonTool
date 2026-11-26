DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS project_manager;

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    registration_number VARCHAR(100) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(255)
);

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role VARCHAR(50) DEFAULT 'employee',
    last_login TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES system_users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending'
);

INSERT INTO companies (name, registration_number) VALUES ('TechCorp', 'TC-001');
INSERT INTO companies (name, registration_number) VALUES ('DataSoft', 'DS-999');
INSERT INTO company_departments (company_id, name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO company_departments (company_id, name, budget) VALUES (1, 'Marketing', 200000.00);
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@techcorp.com');
INSERT INTO system_users (username, email) VALUES ('pm_user', 'pm@techcorp.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Project', 'Manager');
INSERT INTO projects (department_id, title, priority) VALUES (1, 'Cloud Migration', 10);
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Server Setup', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Data Backup', 'in-progress');

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE system_users ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE system_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE companies ADD COLUMN website_url VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;

GRANT SELECT, INSERT, UPDATE ON companies TO service_admin;
GRANT SELECT, INSERT, UPDATE ON company_departments TO service_admin;
GRANT SELECT, INSERT, UPDATE ON system_users TO service_admin;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_admin;
GRANT SELECT ON companies TO project_manager;
GRANT SELECT ON company_departments TO project_manager;
GRANT SELECT ON projects TO project_manager;
GRANT SELECT ON project_tasks TO project_manager;
GRANT SELECT ON project_members TO project_manager;

CREATE INDEX idx_project_title ON projects(title);
CREATE INDEX idx_user_email ON system_users(email);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_dept_company ON company_departments(company_id);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_user_username ON system_users(username);
CREATE INDEX idx_project_status ON project_tasks(status);
CREATE INDEX idx_company_reg ON companies(registration_number);
CREATE INDEX idx_user_role ON system_users(role);
CREATE INDEX idx_project_priority ON projects(priority);
CREATE INDEX idx_task_assignee ON project_tasks(assignee_id);
CREATE INDEX idx_dept_name ON company_departments(name);
CREATE INDEX idx_profile_user ON user_profiles(user_id);
CREATE INDEX idx_company_name ON companies(name);
CREATE INDEX idx_project_dept ON projects(department_id);
CREATE INDEX idx_user_verified ON system_users(is_verified);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_company_active ON companies(is_active);
CREATE INDEX idx_user_last_login ON system_users(last_login);