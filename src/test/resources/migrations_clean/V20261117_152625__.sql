DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code VARCHAR(50),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    internal_ref_num INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50),
    grade_level INTEGER,
    emergency_contact VARCHAR(255),
    social_security_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    project_lead_id INTEGER REFERENCES employees(emp_id),
    client_code VARCHAR(50),
    budget_total INTEGER,
    phase_status VARCHAR(50),
    description TEXT,
    region_code VARCHAR(10)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    deadline DATE,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    reviewer_notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP,
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    special_access_level INTEGER,
    audit_log_id INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN approved_by_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;

INSERT INTO departments (dept_id, dept_name, location, budget_code, established_date, is_active, internal_ref_num) VALUES (1, 'Engineering', 'Building A', 'ENG-001', '2020-01-01', TRUE, 1001);
INSERT INTO departments (dept_id, dept_name, location, budget_code, established_date, is_active, internal_ref_num) VALUES (2, 'Marketing', 'Building B', 'MKT-001', '2020-02-01', TRUE, 1002);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status, grade_level, emergency_contact, social_security_number) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2021-05-15', 85000, 1, 'Full-time', 5, 'Jane Doe', '000-00-0001');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status, grade_level, emergency_contact, social_security_number) VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', '2021-06-01', 95000, 2, 'Full-time', 6, 'Bob Smith', '000-00-0002');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, project_lead_id, client_code, budget_total, phase_status, description, region_code) VALUES (101, 'Alpha Migration', '2023-01-01', '2023-12-31', 1, 1, 'CLIENT_X', 500000, 'Active', 'Moving to cloud', 'US-WEST');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, project_lead_id, client_code, budget_total, phase_status, description, region_code) VALUES (102, 'Beta Launch', '2023-03-01', '2024-03-01', 2, 2, 'CLIENT_Y', 250000, 'Planning', 'Product release', 'US-EAST');

INSERT INTO tasks (task_id, project_id, assigned_to, task_name, deadline, priority, is_completed, estimated_hours, actual_hours, complexity_score, reviewer_notes) VALUES (5001, 101, 1, 'Database Schema Setup', '2023-02-01', 1, FALSE, 40, 0, 3, NULL);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, deadline, priority, is_completed, estimated_hours, actual_hours, complexity_score, reviewer_notes) VALUES (5002, 101, 1, 'Performance Tuning', '2023-03-01', 2, FALSE, 80, 0, 5, NULL);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_at, allocation_percentage, is_lead, special_access_level, audit_log_id) VALUES (1, 101, 1, 'Lead Developer', '2023-01-01', 100, TRUE, 10, 999);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_at, allocation_percentage, is_lead, special_access_level, audit_log_id) VALUES (2, 102, 2, 'Project Manager', '2023-03-01', 50, TRUE, 5, 888);