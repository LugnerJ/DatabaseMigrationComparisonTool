DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO manager_user;
GRANT analyst_role TO analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    status VARCHAR(20),
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    changed_by VARCHAR(50),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    start_date DATE,
    end_date DATE
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON tasks TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON departments TO analyst_role;
GRANT INSERT ON task_comments TO analyst_role;
GRANT SELECT ON task_comments TO manager_role;
GRANT SELECT ON project_assignments TO manager_role;

INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Marketing', 250000.00, 'Building B');
INSERT INTO departments (dept_id, name, budget, location) VALUES (3, 'Sales', 300000.00, 'Building C');
INSERT INTO departments (dept_id, name, budget, location) VALUES (4, 'HR', 150000.00, 'Building D');
INSERT INTO departments (dept_id, name, budget, location) VALUES (5, 'Support', 200000.00, 'Building E');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 78000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-10', 65000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'David', 'Miller', 'david@company.com', 3, '2022-06-01', 70000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Eve', 'Davis', 'eve@company.com', 4, '2018-09-12', 60000);

INSERT INTO tasks (task_id, title, description, assigned_to, priority, status, due_date) VALUES (1, 'Setup Server', 'Configure base infrastructure', 101, 1, 'Open', '2023-12-31');
INSERT INTO tasks (task_id, title, description, assigned_to, priority, status, due_date) VALUES (2, 'Design Logo', 'Create brand identity', 103, 2, 'In Progress', '2023-11-15');
INSERT INTO tasks (task_id, title, description, assigned_to, priority, status, due_date) VALUES (3, 'Sales Pitch', 'Prepare Q4 presentation', 104, 1, 'Pending', '2023-12-01');
INSERT INTO tasks (task_id, title, description, assigned_to, priority, status, due_date) VALUES (4, 'Code Review', 'Review PR 55', 102, 3, 'Completed', '2023-10-30');
INSERT INTO tasks (task_id, title, description, assigned_to, priority, status, due_date) VALUES (5, 'Update Policy', 'Revise leave policy', 105, 2, 'Open', '2024-01-15');

INSERT INTO project_assignments (assignment_id, project_name, emp_id, role_description, start_date) VALUES (1, 'Alpha', 101, 'Lead Developer', '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_name, emp_id, role_description, start_date) VALUES (2, 'Beta', 102, 'DevOps', '2023-02-01');
INSERT INTO project_assignments (assignment_id, project_name, emp_id, role_description, start_date) VALUES (3, 'Gamma', 103, 'Designer', '2023-03-01');
INSERT INTO project_assignments (assignment_id, project_name, emp_id, role_description, start_date) VALUES (4, 'Delta', 104, 'Manager', '2023-04-01');
INSERT INTO project_assignments (assignment_id, project_name, emp_id, role_description, start_date) VALUES (5, 'Epsilon', 105, 'HR Analyst', '2023-05-01');

INSERT INTO audit_logs (log_id, event_type, table_name, record_id, changed_by) VALUES (1, 'INSERT', 'employees', 101, 'admin');
INSERT INTO audit_logs (log_id, event_type, table_name, record_id, changed_by) VALUES (2, 'INSERT', 'employees', 102, 'admin');
INSERT INTO audit_logs (log_id, event_type, table_name, record_id, changed_by) VALUES (3, 'INSERT', 'employees', 103, 'admin');
INSERT INTO audit_logs (log_id, event_type, table_name, record_id, changed_by) VALUES (4, 'INSERT', 'employees', 104, 'admin');
INSERT INTO audit_logs (log_id, event_type, table_name, record_id, changed_by) VALUES (5, 'INSERT', 'employees', 105, 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN skill_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN has_parking BOOLEAN;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_allocation NUMERIC(15,2);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN transaction_hash VARCHAR(64);
ALTER TABLE task_comments ADD COLUMN mood_emoji VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;