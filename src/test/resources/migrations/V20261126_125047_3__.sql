DROP TABLE IF EXISTS project_assignments;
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
    department_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT INSERT ON tasks, task_comments TO developer_role;
GRANT SELECT ON employees, projects, tasks TO intern_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, NOW(), NOW());
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, NOW(), NOW());
INSERT INTO departments VALUES (3, 'Sales', 'Building C', 250000.00, NOW(), NOW());
INSERT INTO departments VALUES (4, 'Marketing', 'Building D', 150000.00, NOW(), NOW());
INSERT INTO departments VALUES (5, 'Support', 'Building E', 80000.00, NOW(), NOW());

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 85000.00, 1, TRUE);
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2020-02-01', 75000.00, 1, TRUE);
INSERT INTO employees VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2021-03-01', 65000.00, 2, TRUE);
INSERT INTO employees VALUES (4, 'David', 'Davis', 'david@company.com', '2021-04-01', 95000.00, 3, TRUE);
INSERT INTO employees VALUES (5, 'Eve', 'Evans', 'eve@company.com', '2022-05-01', 55000.00, 4, TRUE);

INSERT INTO projects VALUES (1, 'Migration V1', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects VALUES (2, 'Database Cleanup', '2023-06-01', '2023-09-01', 1, 'Planning');
INSERT INTO projects VALUES (3, 'Employee Portal', '2023-02-01', '2023-08-01', 2, 'Done');
INSERT INTO projects VALUES (4, 'Client Outreach', '2023-07-01', '2023-12-01', 3, 'Active');
INSERT INTO projects VALUES (5, 'Brand Revamp', '2023-03-01', '2023-06-01', 4, 'Done');

INSERT INTO tasks VALUES (1, 1, 1, 'Setup Database', 'Configure Postgres 16 instance', 1, '2023-02-01 12:00:00');
INSERT INTO tasks VALUES (2, 1, 2, 'Define Schema', 'Create tables and relations', 1, '2023-02-15 12:00:00');
INSERT INTO tasks VALUES (3, 3, 3, 'Policies', 'Define HR policies', 2, '2023-03-01 09:00:00');
INSERT INTO tasks VALUES (4, 4, 4, 'Target List', 'Gather client leads', 3, '2023-08-01 17:00:00');
INSERT INTO tasks VALUES (5, 5, 5, 'Assets', 'Design new logos', 2, '2023-04-01 10:00:00');

INSERT INTO task_comments VALUES (1, 1, 1, 'Initial setup complete', NOW());
INSERT INTO task_comments VALUES (2, 2, 2, 'Schema tables defined', NOW());
INSERT INTO task_comments VALUES (3, 3, 3, 'Policies drafted', NOW());
INSERT INTO task_comments VALUES (4, 4, 4, 'Leads list updated', NOW());
INSERT INTO task_comments VALUES (5, 5, 5, 'Logos approved', NOW());

INSERT INTO project_assignments VALUES (1, 1, 1, 'Lead Dev', NOW());
INSERT INTO project_assignments VALUES (2, 1, 2, 'Junior Dev', NOW());
INSERT INTO project_assignments VALUES (3, 2, 1, 'Lead Dev', NOW());
INSERT INTO project_assignments VALUES (4, 3, 3, 'HR Specialist', NOW());
INSERT INTO project_assignments VALUES (5, 4, 4, 'Sales Lead', NOW());

ALTER TABLE departments ALTER COLUMN location SET DATA TYPE VARCHAR(500);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'New';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN comment_text SET DATA TYPE VARCHAR(2000);