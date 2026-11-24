DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    department_head BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER DEFAULT 0
);

CREATE TABLE project_details (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    budget_allocated INTEGER,
    status VARCHAR(50)
);

CREATE TABLE employee_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES project_details(project_id),
    role_description TEXT,
    hours_per_week INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority INTEGER,
    notes TEXT,
    created_by_user VARCHAR(100),
    last_updated_by VARCHAR(100)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_details TO analyst_user;
GRANT SELECT ON employee_assignments TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_details TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE project_details ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_details ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;

INSERT INTO departments (name, office_location, budget, regional_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG01');
INSERT INTO departments (name, office_location, budget, regional_code) VALUES ('Marketing', 'Building B', 250000.00, 'MKT01');
INSERT INTO departments (name, office_location, budget, regional_code) VALUES ('Human Resources', 'Building C', 150000.00, 'HR01');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'jdoe@example.com', '2020-01-15', 85000, 'Lead Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jsmith@example.com', '2021-03-22', 92000, 'Architect');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Bob', 'Johnson', 'bjohnson@example.com', '2019-07-10', 70000, 'Manager');

INSERT INTO project_details (project_name, description, deadline, priority_level, budget_allocated, status, internal_code) VALUES ('Alpha Phase', 'Development of core modules', '2025-12-31', 1, 100000, 'In Progress', 'PROJ-001');
INSERT INTO project_details (project_name, description, deadline, priority_level, budget_allocated, status, internal_code) VALUES ('Beta Release', 'Testing and QA', '2026-06-30', 2, 50000, 'Planned', 'PROJ-002');

INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed, estimated_hours, priority, due_date) VALUES (1, 'Database Schema Design', 1, FALSE, 40, 1, '2024-05-01');
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed, estimated_hours, priority, due_date) VALUES (1, 'UI Component Implementation', 2, FALSE, 120, 2, '2024-06-15');

INSERT INTO employee_assignments (employee_id, project_id, role_description, hours_per_week, start_date) VALUES (1, 1, 'Lead Backend Engineer', 40, '2024-01-01');
INSERT INTO employee_assignments (employee_id, project_id, role_description, hours_per_week, start_date) VALUES (2, 1, 'Systems Architect', 40, '2024-01-01');

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN access_level VARCHAR(20) DEFAULT 'STANDARD';
ALTER TABLE project_details ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE project_details ADD COLUMN customer_name VARCHAR(255);
ALTER TABLE project_details ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);