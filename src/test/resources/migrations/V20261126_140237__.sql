DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS organization_units;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS auditor_user;

CREATE TABLE organization_units (
    unit_id SERIAL PRIMARY KEY,
    unit_name TEXT NOT NULL,
    region TEXT NOT NULL,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    unit_id INTEGER REFERENCES organization_units(unit_id),
    dept_name TEXT NOT NULL,
    location_code CHAR(3),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER,
    status_code TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assignment TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completion_percentage INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON organization_units TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON organization_units TO staff_role;
GRANT SELECT ON employees TO staff_role;
GRANT SELECT ON departments TO staff_role;
GRANT SELECT ON projects TO staff_role;
GRANT SELECT ON project_members TO staff_role;
GRANT SELECT ON project_tasks TO staff_role;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

INSERT INTO organization_units (unit_name, region, budget_allocation) VALUES ('Engineering', 'North', 5000000.00);
INSERT INTO organization_units (unit_name, region, budget_allocation) VALUES ('Sales', 'West', 2000000.00);
INSERT INTO organization_units (unit_name, region, budget_allocation) VALUES ('Marketing', 'East', 1500000.00);
INSERT INTO organization_units (unit_name, region, budget_allocation) VALUES ('HR', 'Central', 800000.00);
INSERT INTO organization_units (unit_name, region, budget_allocation) VALUES ('Legal', 'South', 600000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 95000.00, 'Director');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Bob', 'Jones', 'bob.jones@corp.com', '2021-03-22', 75000.00, 'Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie.brown@corp.com', '2022-05-10', 60000.00, 'Associate');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Diana', 'Prince', 'diana.prince@corp.com', '2019-11-05', 85000.00, 'Lead');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Edward', 'Norton', 'edward.norton@corp.com', '2023-01-20', 55000.00, 'Intern');

INSERT INTO departments (unit_id, dept_name, location_code, manager_id) VALUES (1, 'Development', 'DEV', 1);
INSERT INTO departments (unit_id, dept_name, location_code, manager_id) VALUES (1, 'QA', 'QAA', 2);
INSERT INTO departments (unit_id, dept_name, location_code, manager_id) VALUES (2, 'Direct Sales', 'SAL', 3);
INSERT INTO departments (unit_id, dept_name, location_code, manager_id) VALUES (3, 'Digital Marketing', 'MAR', 4);
INSERT INTO departments (unit_id, dept_name, location_code, manager_id) VALUES (4, 'Recruitment', 'HUM', 5);

INSERT INTO projects (dept_id, project_name, start_date, priority_level, status_code) VALUES (1, 'Cloud Migration', '2024-01-01', 1, 'ACTIVE');
INSERT INTO projects (dept_id, project_name, start_date, priority_level, status_code) VALUES (1, 'Database Refactor', '2024-02-01', 2, 'PLANNING');
INSERT INTO projects (dept_id, project_name, start_date, priority_level, status_code) VALUES (2, 'Automation Suite', '2024-03-01', 1, 'IN_PROGRESS');
INSERT INTO projects (dept_id, project_name, start_date, priority_level, status_code) VALUES (3, 'Summer Campaign', '2024-05-01', 3, 'PENDING');
INSERT INTO projects (dept_id, project_name, start_date, priority_level, status_code) VALUES (5, 'New Contract Review', '2024-06-01', 2, 'ACTIVE');

INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (1, 3, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (2, 2, 'Project Lead');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (3, 4, 'Tester');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (5, 5, 'Researcher');

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, completion_percentage) VALUES (1, 'Setup environment', 1, '2024-02-15', 100);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, completion_percentage) VALUES (1, 'Data migration', 3, '2024-03-15', 50);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, completion_percentage) VALUES (2, 'Schema design', 2, '2024-03-01', 80);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, completion_percentage) VALUES (3, 'Write test cases', 4, '2024-04-01', 20);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, completion_percentage) VALUES (5, 'Review Terms', 5, '2024-06-15', 0);

ALTER TABLE employees ADD COLUMN seniority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE organization_units ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN phone_extension TEXT;