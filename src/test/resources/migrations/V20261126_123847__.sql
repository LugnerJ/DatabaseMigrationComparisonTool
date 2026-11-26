DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    performance_rating SMALLINT,
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority VARCHAR(20),
    status VARCHAR(20),
    budget_allocated INTEGER,
    lead_employee_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_date DATE,
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level SMALLINT
);

CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    change_description TEXT,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    changed_by_user VARCHAR(50)
);

CREATE TABLE employee_tasks (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES tasks(task_id),
    assignment_date DATE,
    hours_logged INTEGER,
    notes TEXT
);

CREATE TABLE project_assignments (
    pa_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    joined_date DATE,
    left_date DATE,
    is_primary_assignment BOOLEAN
);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_number INTEGER;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN accounting_year INTEGER;
ALTER TABLE departments ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_trail_id INTEGER;

ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(200);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(30);
ALTER TABLE employees ADD COLUMN tax_bracket INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN security_clearance_level SMALLINT;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_history TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON task_history TO reporting_user;
GRANT SELECT ON employee_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (1, 'Engineering', 'New York', 5000000, 'ENG01');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (2, 'HR', 'London', 1000000, 'HR01');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (3, 'Sales', 'Tokyo', 3000000, 'SAL01');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (103, 'Bob', 'Brown', 'bob.brown@corp.com', 3);

INSERT INTO projects (project_id, project_name, status, lead_employee_id) VALUES (5001, 'Migration Alpha', 'Active', 101);
INSERT INTO projects (project_id, project_name, status, lead_employee_id) VALUES (5002, 'Data Warehouse', 'On-Hold', 103);

INSERT INTO tasks (task_id, project_id, task_description, complexity_level) VALUES (9001, 5001, 'Database Schema Setup', 5);
INSERT INTO tasks (task_id, project_id, task_description, complexity_level) VALUES (9002, 5001, 'API Integration', 8);

INSERT INTO employee_tasks (emp_id, task_id, assignment_date, hours_logged) VALUES (101, 9001, '2023-10-01', 40);
INSERT INTO employee_tasks (emp_id, task_id, assignment_date, hours_logged) VALUES (101, 9002, '2023-10-05', 80);

INSERT INTO task_history (task_id, change_description, changed_by_user) VALUES (9001, 'Created initial record', 'admin');
INSERT INTO task_history (task_id, change_description, changed_by_user) VALUES (9002, 'Assigned to dev', 'admin');

INSERT INTO project_assignments (project_id, emp_id, role_name, joined_date) VALUES (5001, 101, 'Lead Developer', '2023-09-01');
INSERT INTO project_assignments (project_id, emp_id, role_name, joined_date) VALUES (5002, 103, 'Manager', '2023-09-01');