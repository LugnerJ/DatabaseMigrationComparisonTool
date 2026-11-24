DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reader;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    status VARCHAR(50),
    due_date DATE
);

CREATE TABLE task_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_date TIMESTAMP
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_message TEXT,
    severity VARCHAR(20),
    recorded_at TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'San Francisco', 200000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Finance', 'Chicago', 300000);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-10', 95000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2019-05-15', 105000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', '2021-03-22', 88000, 2);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (502, 'Data Warehouse', '2023-06-01', '2024-06-01', 102);

INSERT INTO tasks (task_id, project_id, title, priority, status, due_date) VALUES (1001, 501, 'Setup VPC', 1, 'Completed', '2023-02-01');
INSERT INTO tasks (task_id, project_id, title, priority, status, due_date) VALUES (1002, 501, 'Migrate DB', 2, 'In Progress', '2023-03-01');
INSERT INTO tasks (task_id, project_id, title, priority, status, due_date) VALUES (1003, 502, 'Schema Design', 1, 'Pending', '2023-07-01');

INSERT INTO task_assignments (assignment_id, task_id, emp_id, assigned_date) VALUES (1, 1001, 101, CURRENT_TIMESTAMP);
INSERT INTO task_assignments (assignment_id, task_id, emp_id, assigned_date) VALUES (2, 1002, 102, CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status_code INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN estimate_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN role_description VARCHAR(255);
ALTER TABLE task_assignments ADD COLUMN hours_spent INTEGER;
ALTER TABLE project_logs ADD COLUMN user_id INTEGER;
ALTER TABLE project_logs ADD COLUMN request_ip VARCHAR(45);
ALTER TABLE employees RENAME COLUMN middle_name TO legal_middle_name;
ALTER TABLE projects RENAME COLUMN status_code TO internal_status;
ALTER TABLE tasks RENAME COLUMN estimate_hours TO estimated_duration;
ALTER TABLE departments RENAME COLUMN sector TO industry_vertical;
ALTER TABLE task_assignments RENAME COLUMN hours_spent TO logged_hours;
ALTER TABLE project_logs RENAME COLUMN user_id TO operator_id;
ALTER TABLE project_logs RENAME COLUMN request_ip TO client_ip;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE task_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_logs ALTER COLUMN recorded_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_cap NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_emp_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN is_approved BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_logs ADD COLUMN log_type VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;