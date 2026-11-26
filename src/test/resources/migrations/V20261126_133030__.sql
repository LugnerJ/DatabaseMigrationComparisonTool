DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    internal_code VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    office_floor INTEGER
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    birth_date DATE,
    is_full_time BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    priority_level VARCHAR(20),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    objective_summary VARCHAR(500),
    risk_factor FLOAT,
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0,
    is_urgent BOOLEAN DEFAULT FALSE,
    details TEXT,
    created_by VARCHAR(100),
    modified_by VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    hours_allocated INTEGER,
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
GRANT manager_role TO app_user;

INSERT INTO departments (name, location, budget, office_floor) VALUES ('Engineering', 'Building A', 500000, 2);
INSERT INTO departments (name, location, budget, office_floor) VALUES ('Human Resources', 'Building B', 100000, 1);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2023-01-10', 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2023-02-15', 'HR Manager');
INSERT INTO projects (project_name, status, budget_allocated, owner_id, department_id) VALUES ('Cloud Migration', 'In Progress', 250000, 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage) VALUES (1, 'Database Schema Setup', 1, 100);
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage) VALUES (1, 'Security Audits', 1, 50);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Technical Lead', 40);

ALTER TABLE departments ADD COLUMN internal_note TEXT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_reviewed_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN classification_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_dependencies TEXT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_assignments ADD COLUMN review_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_locked BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN batch_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN reporting_manager VARCHAR(100);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN escalation_path VARCHAR(200);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employees ADD COLUMN tax_residency VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(100);