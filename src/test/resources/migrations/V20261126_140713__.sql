DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS db_admin_user;

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE db_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_members TO employee_role;
GRANT SELECT ON project_tasks TO employee_role;

GRANT manager_role TO db_admin_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'London', 200000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (101, 'John', 'Doe', 'john.doe@company.com', 1, 90000, '2020-01-15');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 2, 85000, '2021-03-22');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (500, 'Cloud Migration', '2023-06-01', '2024-06-01', 1, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (501, 'Internal Audit', '2023-07-01', '2023-12-31', 2, 'Pending');
INSERT INTO project_members (project_id, emp_id, role_name) VALUES (500, 101, 'Lead Engineer');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (500, 'Setup VPC', 101, '2023-07-15');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (500, 'Database Schema Design', 101, '2023-08-01');
INSERT INTO project_assignments (task_id, notes) VALUES (1, 'Started migration phase');
INSERT INTO project_assignments (task_id, notes) VALUES (2, 'Drafting initial tables');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_allocated INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN delivery_date DATE;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN archieved BOOLEAN DEFAULT FALSE;