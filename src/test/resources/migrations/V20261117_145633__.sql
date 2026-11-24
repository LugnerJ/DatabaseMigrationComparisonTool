DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS db_admin_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE db_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50),
    preferred_language VARCHAR(10)
);

CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    manager_id INTEGER,
    budget_allocation NUMERIC(15, 2),
    location_office VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    status VARCHAR(50),
    priority_level INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_assigned VARCHAR(100),
    joined_date DATE,
    workload_percentage INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users_profiles(user_id),
    task_title VARCHAR(255),
    task_description TEXT,
    due_date TIMESTAMP,
    completion_status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    is_milestone BOOLEAN
);

ALTER TABLE users_profiles ADD COLUMN internal_rank VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN verification_token VARCHAR(256);
ALTER TABLE users_profiles ADD COLUMN password_hash VARCHAR(256);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN department_assignment INTEGER;
ALTER TABLE users_profiles ADD COLUMN office_building VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN bio_text TEXT;
ALTER TABLE users_profiles ADD COLUMN profile_picture_url VARCHAR(500);

ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN primary_contact_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN working_hours_start TIME;
ALTER TABLE company_departments ADD COLUMN working_hours_end TIME;
ALTER TABLE company_departments ADD COLUMN requires_security_clearance BOOLEAN;
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE company_departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE company_departments ADD COLUMN accounting_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN business_unit_id INTEGER;

ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN external_client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN complexity_rating INTEGER;
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN;

GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON users_profiles TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON project_members TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO db_admin_user;

CREATE INDEX idx_user_username ON users_profiles(username);
CREATE INDEX idx_dept_code ON company_departments(dept_code);
CREATE INDEX idx_project_dept ON projects(dept_id);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_user_email ON users_profiles(email);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_dept_manager ON company_departments(manager_id);
CREATE INDEX idx_project_lead ON projects(project_lead_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_user_id);
CREATE INDEX idx_projects_name ON projects(project_name);
CREATE INDEX idx_departments_name ON company_departments(dept_name);