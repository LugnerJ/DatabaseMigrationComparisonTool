DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS app_admin;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    priority SMALLINT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    worked_hours INTEGER,
    log_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_logs TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;

GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE employees TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE tasks TO reporting_user;
GRANT SELECT ON TABLE task_logs TO reporting_user;
GRANT SELECT ON TABLE project_assignments TO reporting_user;

INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'Sales', 300000.00, 'San Francisco');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (3, 'HR', 150000.00, 'Chicago');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@example.com', 1, '2020-01-15', 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@example.com', 1, '2021-03-22', 88000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', 2, '2019-11-05', 72000);

INSERT INTO projects (project_id, project_name, start_date, deadline, priority) VALUES (50, 'Database Migration', '2023-01-01', '2024-01-01', 1);
INSERT INTO projects (project_id, project_name, start_date, deadline, priority) VALUES (51, 'Web Portal', '2023-06-01', '2024-06-01', 2);

INSERT INTO tasks (task_id, project_id, assigned_to, task_description, status, estimated_hours) VALUES (1001, 50, 101, 'Setup schema', 'Completed', 40);
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, status, estimated_hours) VALUES (1002, 50, 102, 'Data import', 'In Progress', 80);
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, status, estimated_hours) VALUES (1003, 51, 101, 'Frontend UI', 'Pending', 120);

ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN seniority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE tasks ADD COLUMN completion_date DATE;
ALTER TABLE task_logs ADD COLUMN verified_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

INSERT INTO task_logs (task_id, worked_hours, notes) VALUES (1001, 8, 'Initial setup');
INSERT INTO task_logs (task_id, worked_hours, notes) VALUES (1002, 4, 'Mapping tables');
INSERT INTO task_logs (task_id, worked_hours, notes) VALUES (1001, 2, 'Reviewing schemas');

ALTER TABLE employees ADD COLUMN vacation_days INTEGER DEFAULT 20;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_logs ADD COLUMN approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255)