DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    status VARCHAR(20),
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT ON tasks TO staff_user;
GRANT SELECT ON project_assignments TO staff_user;

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments VALUES (2, 'Sales', 'US-CA');
INSERT INTO departments VALUES (3, 'Marketing', 'UK-LDN');
INSERT INTO departments VALUES (4, 'HR', 'DE-BER');
INSERT INTO departments VALUES (5, 'Legal', 'FR-PAR');

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 92000, 1);
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bbrown@corp.com', '2019-11-10', 78000, 2);
INSERT INTO employees VALUES (104, 'Alice', 'White', 'awhite@corp.com', '2022-06-05', 88000, 3);
INSERT INTO employees VALUES (105, 'Charlie', 'Davis', 'cdavis@corp.com', '2023-01-20', 75000, 2);

INSERT INTO projects VALUES (10, 'Alpha Platform', 500000.00, '2023-01-01', '2023-12-31', 1);
INSERT INTO projects VALUES (11, 'Beta Analytics', 250000.00, '2023-02-01', '2024-06-30', 2);
INSERT INTO projects VALUES (12, 'Gamma Portal', 150000.00, '2023-05-15', '2023-12-01', 3);

INSERT INTO tasks VALUES (1001, 10, 'Database Schema Setup', 'COMPLETED', 101);
INSERT INTO tasks VALUES (1002, 10, 'API Authentication', 'IN_PROGRESS', 102);
INSERT INTO tasks VALUES (1003, 11, 'Market Research', 'PENDING', 103);
INSERT INTO tasks VALUES (1004, 12, 'UI Prototyping', 'COMPLETED', 104);
INSERT INTO tasks VALUES (1005, 11, 'Client Onboarding', 'PENDING', 105);

INSERT INTO project_assignments VALUES (1, 10, 101, 'Lead Developer', 40);
INSERT INTO project_assignments VALUES (2, 10, 102, 'Backend Dev', 40);
INSERT INTO project_assignments VALUES (3, 11, 103, 'Sales Lead', 20);
INSERT INTO project_assignments VALUES (4, 12, 104, 'Designer', 30);
INSERT INTO project_assignments VALUES (5, 11, 105, 'Support', 25);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_employee_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE projects ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(200);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_review_date DATE;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN license_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_access_timestamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN status_log VARCHAR(500);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN current_project_id INTEGER REFERENCES projects(project_id);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE employees ADD COLUMN skill_set VARCHAR(500);
ALTER TABLE departments ADD COLUMN net_worth NUMERIC(18, 2);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_manager_name VARCHAR(100)