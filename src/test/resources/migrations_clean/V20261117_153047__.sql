DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS app_admin;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    user_name VARCHAR(100),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

INSERT INTO departments (name, location, budget_code) VALUES ('Engineering', 'Building A', 'ENG-001');
INSERT INTO departments (name, location, budget_code) VALUES ('Human Resources', 'Building B', 'HR-002');
INSERT INTO departments (name, location, budget_code) VALUES ('Marketing', 'Building C', 'MKT-003');
INSERT INTO departments (name, location, budget_code) VALUES ('Sales', 'Building D', 'SLS-004');
INSERT INTO departments (name, location, budget_code) VALUES ('Finance', 'Building E', 'FIN-005');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Bob', 'Jones', 'bob@company.com', '2019-05-20', 72000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-03-10', 65000.00, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('David', 'Davis', 'david@company.com', '2022-07-22', 90000.00, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Eve', 'Evans', 'eve@company.com', '2018-11-02', 95000.00, 4);

INSERT INTO projects (title, start_date, end_date, priority_level, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (title, start_date, end_date, priority_level, status) VALUES ('HR Portal Update', '2023-06-01', '2023-09-01', 2, 'Pending');
INSERT INTO projects (title, start_date, end_date, priority_level, status) VALUES ('Marketing Campaign', '2023-08-01', '2023-11-01', 3, 'Not Started');

INSERT INTO project_tasks (project_id, task_name, estimated_hours, assigned_to, deadline) VALUES (1, 'Database Schema Design', 40, 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, assigned_to, deadline) VALUES (1, 'API Development', 80, 2, '2023-05-01 17:00:00');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, assigned_to, deadline) VALUES (2, 'Security Audit', 20, 3, '2023-08-15 17:00:00');

INSERT INTO audit_logs (action_type, table_name, user_name, details) VALUES ('INSERT', 'departments', 'admin', 'Created initial departments');
INSERT INTO audit_logs (action_type, table_name, user_name, details) VALUES ('INSERT', 'employees', 'admin', 'Onboarded new engineering staff');
INSERT INTO audit_logs (action_type, table_name, user_name, details) VALUES ('INSERT', 'projects', 'admin', 'Initialized Q3 project roadmap');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

INSERT INTO audit_logs (action_type, table_name, user_name, details) VALUES ('UPDATE', 'schema_change', 'migration_tool', 'Added columns to employees, projects, tasks, departments');