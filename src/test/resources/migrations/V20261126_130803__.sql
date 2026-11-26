DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(200),
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    posted_at TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    changed_by VARCHAR(50),
    timestamp TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO intern_user;
GRANT SELECT, INSERT, UPDATE ON projects, tasks TO manager_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments VALUES (2, 'Design', 200000.00, 'Building B');
INSERT INTO departments VALUES (3, 'HR', 100000.00, 'Building C');
INSERT INTO departments VALUES (4, 'Sales', 300000.00, 'Building D');
INSERT INTO departments VALUES (5, 'Research', 600000.00, 'Building E');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 95000, 'Active');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 85000, 'Active');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-20', 75000, 'Active');
INSERT INTO employees VALUES (104, 'David', 'Wilson', 'david@company.com', 3, '2022-05-01', 65000, 'Active');
INSERT INTO employees VALUES (105, 'Eve', 'Davis', 'eve@company.com', 4, '2023-01-10', 70000, 'Active');

INSERT INTO projects VALUES (10, 'Cloud Migration', '2024-01-01', '2024-12-31', 1);
INSERT INTO projects VALUES (11, 'UI Redesign', '2024-02-01', '2024-06-01', 2);
INSERT INTO projects VALUES (12, 'Policy Update', '2024-03-01', '2024-04-01', 3);

INSERT INTO tasks VALUES (1001, 10, 101, 'Setup VPC', 1, '2024-02-01 09:00:00');
INSERT INTO tasks VALUES (1002, 10, 102, 'Deploy Cluster', 1, '2024-03-01 09:00:00');
INSERT INTO tasks VALUES (1003, 11, 103, 'Wireframe', 2, '2024-03-15 17:00:00');

INSERT INTO task_comments VALUES (5001, 1001, 'Needs more capacity', 101, '2024-01-15 10:00:00');
INSERT INTO task_comments VALUES (5002, 1002, 'Pending approval', 102, '2024-02-15 11:00:00');

INSERT INTO audit_logs VALUES (1, 'tasks', 'INSERT', 'admin', '2024-01-01 08:00:00');
INSERT INTO audit_logs VALUES (2, 'projects', 'UPDATE', 'admin', '2024-02-01 08:00:00');

INSERT INTO project_assignments VALUES (1, 10, 101, 'Lead');
INSERT INTO project_assignments VALUES (2, 10, 102, 'Backend');
INSERT INTO project_assignments VALUES (3, 11, 103, 'Designer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE audit_logs ADD COLUMN severity INTEGER;
ALTER TABLE employees ADD COLUMN internal_id UUID DEFAULT gen_random_uuid();
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE departments ADD COLUMN parent_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN execution_time INTERVAL;