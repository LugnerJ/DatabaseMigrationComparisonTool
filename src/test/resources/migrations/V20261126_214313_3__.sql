DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code CHAR(10)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    description TEXT,
    manager_id INTEGER REFERENCES employees(employee_id),
    project_code VARCHAR(50) UNIQUE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    priority VARCHAR(20),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hourly_rate NUMERIC(10, 2)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, location, budget, internal_code) VALUES ('Research', 'New York', 500000.00, 'R-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Development', 'San Francisco', 750000.00, 'D-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'Chicago', 300000.00, 'M-001');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 95000.00, 1, 'Senior Researcher');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', '2019-05-20', 88000.00, 2, 'Software Engineer');

INSERT INTO projects (project_name, start_date, end_date, budget_allocated, manager_id, project_code) VALUES ('Alpha Growth', '2023-01-01', '2023-12-31', 100000.00, 1, 'PRJ-A1');
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, manager_id, project_code) VALUES ('Beta System', '2023-02-01', '2024-02-01', 150000.00, 2, 'PRJ-B2');

INSERT INTO tasks (project_id, task_name, estimated_hours, actual_hours, status, priority, assigned_to, due_date) VALUES (1, 'Initial Analysis', 40, 35, 'COMPLETED', 'HIGH', 1, '2023-03-01');
INSERT INTO tasks (project_id, task_name, estimated_hours, actual_hours, status, priority, assigned_to, due_date) VALUES (2, 'Database Schema', 80, 70, 'IN_PROGRESS', 'CRITICAL', 2, '2023-06-01');

INSERT INTO project_assignments (project_id, employee_id, role_description, hourly_rate) VALUES (1, 1, 'Lead Researcher', 120.00);
INSERT INTO project_assignments (project_id, employee_id, role_description, hourly_rate) VALUES (2, 2, 'Lead Developer', 110.00);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3,2);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN license_key VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN steering_committee_members VARCHAR(255);
ALTER TABLE tasks ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN quarterly_review_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN auto_complete BOOLEAN;
ALTER TABLE departments ADD COLUMN annual_audit_date DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN office_building_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE departments ADD COLUMN is_public_facing BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholder_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN external_ticket_id VARCHAR(50)