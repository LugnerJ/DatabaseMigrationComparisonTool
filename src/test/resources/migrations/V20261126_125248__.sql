DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    title VARCHAR(200) NOT NULL,
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,
    priority INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(200),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT manager_role TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000, 'Building E');

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 85000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 75000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-20', 65000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'David', 'Davis', 'david@company.com', '2022-01-05', 60000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Eve', 'Evans', 'eve@company.com', '2018-11-12', 95000);

INSERT INTO projects (dept_id, title, status, start_date, priority) VALUES (1, 'Cloud Migration', 'In Progress', '2023-01-01', 1);
INSERT INTO projects (dept_id, title, status, start_date, priority) VALUES (1, 'API Refactoring', 'Planning', '2023-02-01', 2);
INSERT INTO projects (dept_id, title, status, start_date, priority) VALUES (2, 'Q3 Campaign', 'Not Started', '2023-07-01', 3);
INSERT INTO projects (dept_id, title, status, start_date, priority) VALUES (4, 'Audit 2023', 'Active', '2023-01-15', 1);
INSERT INTO projects (dept_id, title, status, start_date, priority) VALUES (5, 'Expansion', 'Planning', '2023-09-01', 2);

INSERT INTO tasks (project_id, assigned_to, title, description) VALUES (1, 1, 'Setup Instances', 'Configure AWS EC2 instances');
INSERT INTO tasks (project_id, assigned_to, title, description) VALUES (1, 2, 'Database Migration', 'Migrate tables to RDS');
INSERT INTO tasks (project_id, assigned_to, title, description) VALUES (2, 1, 'Review Code', 'Peer review of PR 101');
INSERT INTO tasks (project_id, assigned_to, title, description) VALUES (4, 5, 'Collect Invoices', 'Gather Q1 invoices');
INSERT INTO tasks (project_id, assigned_to, title, description) VALUES (3, 3, 'Create Graphics', 'Design marketing materials');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN severity INTEGER;
ALTER TABLE departments ADD COLUMN department_head INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15, 2);