DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 300000.00, 'San Francisco');

INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 95000, '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 85000, '2021-03-22', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 70000, '2019-11-05', 2);

INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Cloud Infrastructure', '2023-06-01', '2024-06-01', 2, 'Planning');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');

INSERT INTO project_tasks (project_id, task_name, description, priority, due_date, is_completed) VALUES (1, 'Schema Design', 'Create tables', 1, '2023-02-01', TRUE);
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date, is_completed) VALUES (1, 'Data Migration', 'Move data', 2, '2023-05-01', FALSE);
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date, is_completed) VALUES (2, 'Networking', 'Setup VPC', 1, '2023-07-01', FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE project_members ADD COLUMN leave_date DATE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN ticket_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE project_members ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE project_members ADD COLUMN assigned_by INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_members ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_assessment VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(100);
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN status_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN public_facing BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50)