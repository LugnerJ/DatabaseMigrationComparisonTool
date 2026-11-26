DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS app_manager_role;
DROP ROLE IF EXISTS migration_user;

CREATE ROLE app_user_role;
CREATE ROLE app_manager_role;
CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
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
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    hours_allocated INTEGER,
    PRIMARY KEY (project_id, emp_id)
);

CREATE TABLE user_roles (
    user_id INTEGER,
    role_name VARCHAR(50),
    granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    user_name VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_manager_role;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 100000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Building C', 250000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 300000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Finance', 'Building E', 200000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 88000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-06-10', 75000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'David', 'Davis', 'david@company.com', 3, '2022-11-05', 82000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Eve', 'Evans', 'eve@company.com', 4, '2023-01-20', 70000);

INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority) VALUES (1, 'Cloud Migration', '2023-05-01', 101, 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority) VALUES (2, 'Mobile App Dev', '2023-06-01', 102, 'Planning', 2);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, complexity_score) VALUES (501, 1, 'Analyze legacy DB', 101, 5);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, complexity_score) VALUES (502, 1, 'Configure AWS', 102, 8);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, complexity_score) VALUES (503, 2, 'Design UI', 104, 3);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, complexity_score) VALUES (504, 2, 'API Setup', 101, 7);

INSERT INTO audit_logs (table_name, action_type, user_name, details) VALUES ('projects', 'INSERT', 'admin', 'Created Cloud Migration project');
INSERT INTO audit_logs (table_name, action_type, user_name, details) VALUES ('employees', 'UPDATE', 'admin', 'Updated salary for Alice');
INSERT INTO audit_logs (table_name, action_type, user_name, details) VALUES ('departments', 'INSERT', 'admin', 'Added Finance department');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN affected_id INTEGER;
ALTER TABLE user_roles ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE user_roles ADD COLUMN access_scope VARCHAR(50);
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_members ADD COLUMN productivity_rating INTEGER;

INSERT INTO audit_logs (table_name, action_type, user_name, details, severity_level) VALUES ('employees', 'SCHEMA_CHANGE', 'migration_user', 'Added contact fields', 'LOW');
INSERT INTO audit_logs (table_name, action_type, user_name, details, severity_level) VALUES ('projects', 'SCHEMA_CHANGE', 'migration_user', 'Added project budgeting', 'LOW');
INSERT INTO audit_logs (table_name, action_type, user_name, details, severity_level) VALUES ('departments', 'SCHEMA_CHANGE', 'migration_user', 'Added hierarchy fields', 'LOW');