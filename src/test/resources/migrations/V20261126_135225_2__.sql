DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(id),
    is_manager BOOLEAN DEFAULT FALSE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id),
    budget_allocated NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_employee_id INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority INTEGER,
    created_by VARCHAR(100),
    last_modified_by VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);

ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);

ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN technical_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_link VARCHAR(500);

ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);

INSERT INTO departments (name, location, budget, internal_code, region, floor_number, building_code, contact_email) 
VALUES ('Engineering', 'New York', 1500000.00, 'ENG01', 'North', 5, 'B101', 'eng@corp.com');

INSERT INTO departments (name, location, budget, internal_code, region, floor_number, building_code, contact_email) 
VALUES ('Marketing', 'London', 800000.00, 'MKT02', 'EMEA', 2, 'B202', 'mkt@corp.com');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, is_manager, job_title, phone_number) 
VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 95000.00, 1, TRUE, 'Director', '555-0101');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, is_manager, job_title, phone_number) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 85000.00, 1, FALSE, 'Senior Dev', '555-0102');

INSERT INTO projects (project_code, title, description, start_date, end_date, status, department_id, budget_allocated, priority_level) 
VALUES ('PROJ-A', 'Cloud Migration', 'Migrate legacy app to AWS', '2023-01-01', '2024-01-01', 'IN_PROGRESS', 1, 250000.00, 3);

INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, description, due_date, status, estimated_hours, actual_hours, priority) 
VALUES (1, 2, 'Database Schema Design', 'Draft the tables', '2023-02-01', 'COMPLETED', 40, 35, 2);

ALTER TABLE project_tasks ADD COLUMN audit_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;

ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;