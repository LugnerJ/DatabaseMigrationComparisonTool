DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    industry_sector VARCHAR(100),
    established_date DATE,
    registration_number VARCHAR(50) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50),
    contact_email VARCHAR(255)
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget_allocation NUMERIC(15, 2),
    head_of_department VARCHAR(150),
    creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(150),
    email_address VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    employment_date DATE,
    access_level INTEGER DEFAULT 1,
    last_login_time TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    status_indicator VARCHAR(20),
    priority_rating INTEGER,
    estimated_cost NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_user_id INTEGER REFERENCES users(user_id),
    due_date DATE,
    completion_percentage INTEGER,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;

GRANT SELECT ON companies TO data_analyst;
GRANT SELECT ON company_departments TO data_analyst;
GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE companies ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE companies ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE companies ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE companies ADD COLUMN primary_contact_name VARCHAR(150);
ALTER TABLE companies ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(150);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(30);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE projects ADD COLUMN current_milestone INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(10, 2);
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocking_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(50);

INSERT INTO companies (company_name, industry_sector, registration_number) VALUES ('TechFlow Solutions', 'Software', 'REG-001');
INSERT INTO company_departments (company_id, department_name) SELECT company_id, 'Engineering' FROM companies WHERE company_name = 'TechFlow Solutions';
INSERT INTO users (username, email_address, department_id) SELECT 'admin_user', 'admin@techflow.com', department_id FROM company_departments LIMIT 1;