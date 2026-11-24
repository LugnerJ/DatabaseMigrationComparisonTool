DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary DECIMAL(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    manager_emp_id INTEGER REFERENCES employees(emp_id),
    description TEXT
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to_emp_id INTEGER REFERENCES employees(emp_id),
    complexity_score INTEGER,
    estimated_hours DECIMAL(10, 2)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO manager_user;

GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE project_members TO analyst_user;
GRANT SELECT ON TABLE project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 75000.00, 2);
INSERT INTO projects (project_id, project_name, start_date, priority_level, dept_id, manager_emp_id) VALUES (50, 'System Upgrade', '2023-01-01', 1, 1, 101);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, complexity_score, estimated_hours) VALUES (1001, 50, 'Database Migration', '2024-12-31', 9, 120.5);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, complexity_score, estimated_hours) VALUES (1002, 50, 'Refactor API', '2024-11-20', 7, 80.0);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'PLANNING';
ALTER TABLE projects ADD COLUMN total_budget DECIMAL(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated DECIMAL(10, 2);
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;