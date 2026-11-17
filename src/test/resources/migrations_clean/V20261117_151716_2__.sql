DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    founded_date DATE,
    registration_number VARCHAR(100) UNIQUE,
    tax_id VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    hq_address TEXT,
    contact_email VARCHAR(255),
    website_url VARCHAR(255),
    annual_revenue NUMERIC(15, 2),
    industry_type VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER NOT NULL REFERENCES companies(company_id),
    department_name VARCHAR(150) NOT NULL,
    cost_center_code VARCHAR(50),
    budget_limit NUMERIC(12, 2),
    manager_name VARCHAR(200),
    location_office VARCHAR(100),
    is_operational BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2),
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(20),
    ssn_hash VARCHAR(255),
    performance_rating INTEGER DEFAULT 3,
    last_review_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    start_date DATE,
    deadline_date DATE,
    priority_level INTEGER,
    budget_allocated NUMERIC(12, 2),
    status_label VARCHAR(50),
    owner_email VARCHAR(255),
    is_public BOOLEAN DEFAULT FALSE,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES employee_projects(project_id),
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP WITH TIME ZONE,
    difficulty_score INTEGER,
    feedback_notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON companies TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON companies TO data_analyst_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON employee_projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

ALTER TABLE companies ADD COLUMN internal_notes TEXT;
ALTER TABLE companies ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE companies ADD COLUMN audit_trail_id UUID;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN remote_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN employee_id_card_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN primary_skill_set VARCHAR(200);
ALTER TABLE employees ADD COLUMN secondary_skill_set VARCHAR(200);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employee_projects ADD COLUMN cloud_resource_id VARCHAR(255);
ALTER TABLE employee_projects ADD COLUMN environment_stage VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

INSERT INTO companies (company_name, registration_number) VALUES ('TechFlow Corp', 'REG-1001-A');
INSERT INTO departments (company_id, department_name) VALUES (1, 'Engineering');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (1, 'John', 'Doe', 'john.doe@techflow.com', '2023-01-15');
INSERT INTO employee_projects (project_name, department_id) VALUES ('Migration Alpha', 1);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (1, 'Database Schema Setup', 24.5);