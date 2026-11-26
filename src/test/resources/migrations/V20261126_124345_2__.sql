DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS db_user_01;
DROP ROLE IF EXISTS db_user_02;

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER db_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO db_user_01;
GRANT employee_role TO db_user_02;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name TEXT,
    description TEXT
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20),
    phone_number VARCHAR(20),
    address TEXT,
    birth_date DATE,
    emergency_contact VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    total_budget NUMERIC(15, 2),
    project_lead_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    phase VARCHAR(50),
    notes TEXT,
    compliance_code VARCHAR(10),
    tags TEXT[]
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_level VARCHAR(20),
    milestone_id INTEGER,
    created_by VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_primary BOOLEAN DEFAULT FALSE,
    reporting_line VARCHAR(100),
    access_level VARCHAR(20),
    remarks TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON tasks TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN quality_score NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN internal_reference_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;

INSERT INTO departments (dept_name, location, budget, is_active) VALUES ('Engineering', 'Building A', 500000.00, TRUE);
INSERT INTO departments (dept_name, location, budget, is_active) VALUES ('Sales', 'Building B', 250000.00, TRUE);
INSERT INTO departments (dept_name, location, budget, is_active) VALUES ('HR', 'Building C', 150000.00, TRUE);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-01', 80000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-02-15', 90000, 1);

INSERT INTO projects (project_name, start_date, priority, dept_id, status) VALUES ('Migration Alpha', '2023-01-01', 1, 1, 'Active');
INSERT INTO projects (project_name, start_date, priority, dept_id, status) VALUES ('Sales Tool Upgrade', '2023-05-01', 2, 2, 'Planning');

INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Initial Schema Design', 1, 40);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Data Migration Scripting', 2, 80);

INSERT INTO project_assignments (project_id, emp_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Developer', 100);
INSERT INTO project_assignments (project_id, emp_id, role_description, allocation_percentage) VALUES (1, 2, 'Database Admin', 50);

ALTER TABLE employees RENAME COLUMN middle_name TO middle_initial;
ALTER TABLE projects RENAME COLUMN version_number TO schema_version;
ALTER TABLE tasks RENAME COLUMN quality_score TO task_rating;
ALTER TABLE departments RENAME COLUMN division_code TO div_code;
ALTER TABLE project_assignments RENAME COLUMN remarks TO internal_notes;

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12, 2);
ALTER TABLE tasks ALTER COLUMN estimated_hours TYPE NUMERIC(10, 2);
ALTER TABLE projects ALTER COLUMN priority TYPE SMALLINT;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage TYPE NUMERIC(5, 2);
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(150);

ALTER TABLE employees SET (fillfactor = 90);
ALTER TABLE projects SET (fillfactor = 85);
ALTER TABLE tasks SET (fillfactor = 80);
ALTER TABLE departments SET (fillfactor = 95);
ALTER TABLE project_assignments SET (fillfactor = 80);