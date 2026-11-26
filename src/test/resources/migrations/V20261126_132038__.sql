DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS john_doe;
DROP ROLE IF EXISTS jane_smith;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER john_doe WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER jane_smith WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT manager_role TO john_doe;
GRANT developer_role TO jane_smith;

ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN content SET NOT NULL;

INSERT INTO departments (department_name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (department_name, budget, location) VALUES ('Human Resources', 150000, 'Building B');
INSERT INTO departments (department_name, budget, location) VALUES ('Marketing', 250000, 'Building C');
INSERT INTO departments (department_name, budget, location) VALUES ('Sales', 300000, 'Building D');
INSERT INTO departments (department_name, budget, location) VALUES ('Research', 1000000, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 90000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 95000, '2019-05-22');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Johnson', 'alice.j@example.com', 2, 75000, '2021-03-10');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Brown', 'bob.b@example.com', 3, 80000, '2022-07-01');

INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Cloud Deployment', '2023-06-01', '2024-06-01', 'Planning');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Security Audit', '2023-09-01', '2023-11-01', 'Active');

INSERT INTO tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (1, 1, 'Setup Tables', 'Define schema structures', 1, '2023-02-01');
INSERT INTO tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (1, 2, 'Data Import', 'Load historical data', 2, '2023-03-01');
INSERT INTO tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (2, 2, 'Configure VPC', 'Set up networking', 1, '2023-07-01');

INSERT INTO task_comments (task_id, employee_id, content) VALUES (1, 2, 'Schema defined successfully.');
INSERT INTO task_comments (task_id, employee_id, content) VALUES (1, 1, 'Reviewing the constraints.');

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 2, 'Architect');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);