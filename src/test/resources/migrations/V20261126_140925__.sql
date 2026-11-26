DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS organization_units;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE organization_units (
    unit_id SERIAL PRIMARY KEY,
    unit_name VARCHAR(255) NOT NULL,
    region_code VARCHAR(10),
    established_date DATE,
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    unit_id INTEGER REFERENCES organization_units(unit_id),
    performance_score INTEGER,
    contact_number VARCHAR(50)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150),
    head_id INTEGER REFERENCES employees(employee_id),
    location_city VARCHAR(100),
    floor_number INTEGER,
    operational_hours VARCHAR(50),
    max_capacity INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    total_estimated_hours INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    assignment_date DATE,
    is_lead BOOLEAN
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_index INTEGER,
    verification_required BOOLEAN
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON organization_units TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON organization_units TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_members TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO organization_units (unit_name, region_code, established_date, budget_limit, description) 
VALUES ('Central Operations', 'EU-01', '2020-01-01', 500000.00, 'Main hub for operational excellence');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title, unit_id) 
VALUES ('John', 'Doe', 'john.doe@org.com', '2021-05-15', 75000, 'Lead Engineer', 1);

INSERT INTO departments (dept_name, head_id, location_city, floor_number) 
VALUES ('Engineering', 1, 'Berlin', 3);

INSERT INTO projects (project_name, dept_id, start_date, deadline, status, priority_level) 
VALUES ('Migration Alpha', 1, '2023-01-01', '2024-01-01', 'IN_PROGRESS', 1);

INSERT INTO project_members (project_id, employee_id, role_assigned, assignment_date, is_lead) 
VALUES (1, 1, 'Project Lead', '2023-01-05', TRUE);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, complexity_index) 
VALUES (1, 'Initial Setup', 1, '2023-02-01', 5);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, complexity_index) 
VALUES (1, 'Schema Design', 1, '2023-03-01', 8);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, complexity_index) 
VALUES (1, 'Data Validation', 1, '2023-04-01', 3);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, complexity_index) 
VALUES (1, 'Reporting', 1, '2023-05-01', 2);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, complexity_index) 
VALUES (1, 'Optimization', 1, '2023-06-01', 9);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, complexity_index) 
VALUES (1, 'Testing', 1, '2023-07-01', 4);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, complexity_index) 
VALUES (1, 'Documentation', 1, '2023-08-01', 1);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, complexity_index) 
VALUES (1, 'Final Review', 1, '2023-09-01', 6);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, complexity_index) 
VALUES (1, 'Release', 1, '2023-10-01', 7);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, complexity_index) 
VALUES (1, 'Support', 1, '2023-11-01', 2);

ALTER TABLE employees ALTER COLUMN salary SET DATA TYPE BIGINT;
ALTER TABLE projects ALTER COLUMN total_estimated_hours SET DATA TYPE INTEGER;
ALTER TABLE departments ALTER COLUMN max_capacity SET DATA TYPE INTEGER;
ALTER TABLE organization_units ALTER COLUMN unit_name SET DATA TYPE VARCHAR(500);
ALTER TABLE project_members ALTER COLUMN role_assigned SET DATA TYPE VARCHAR(200);
ALTER TABLE project_tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(1000)