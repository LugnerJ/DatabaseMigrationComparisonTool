DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title TEXT,
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    budget INTEGER,
    status TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title TEXT NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;

GRANT SELECT ON departments TO dev_user;
GRANT SELECT ON employees TO dev_user;
GRANT SELECT ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user;
GRANT SELECT, INSERT ON task_comments TO dev_user;

INSERT INTO departments (name, code, office_location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, office_location) VALUES ('Human Resources', 'HR', 'Building B');
INSERT INTO departments (name, code, office_location) VALUES ('Marketing', 'MKT', 'Building C');
INSERT INTO departments (name, code, office_location) VALUES ('Finance', 'FIN', 'Building D');
INSERT INTO departments (name, code, office_location) VALUES ('Sales', 'SLS', 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 95000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 85000, 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-01', 70000, 'HR Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Diana', 'Prince', 'diana@company.com', '2022-02-20', 75000, 'Marketing Lead');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 'Eve', 'Davis', 'eve@company.com', '2018-11-12', 90000, 'Financial Analyst');

INSERT INTO projects (department_id, title, description, start_date, budget, status) VALUES (1, 'Core Migration', 'Move data to Postgres', '2023-01-01', 50000, 'In Progress');
INSERT INTO projects (department_id, title, description, start_date, budget, status) VALUES (3, 'Rebranding', 'Global rebranding campaign', '2023-05-01', 120000, 'Planned');

INSERT INTO tasks (project_id, assigned_to, title, details, priority, deadline) VALUES (1, 1, 'Setup Database', 'Configure clusters', 1, '2023-06-01 12:00:00');
INSERT INTO tasks (project_id, assigned_to, title, details, priority, deadline) VALUES (1, 2, 'Migration Script', 'Write SQL for legacy migration', 2, '2023-06-15 17:00:00');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial configuration completed successfully.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Starting the load balancing setup.');

ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN target_completion_date DATE;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;

UPDATE projects SET complexity_level = 3 WHERE budget > 100000;
UPDATE employees SET salary = salary * 1.05 WHERE job_title = 'Developer';
UPDATE tasks SET actual_hours = 10 WHERE id = 1;
UPDATE departments SET office_location = 'Building A-Wing' WHERE code = 'ENG';
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;

ALTER TABLE employees ALTER COLUMN salary TYPE BIGINT;
ALTER TABLE projects ALTER COLUMN budget TYPE BIGINT;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type TEXT,
    table_name TEXT,
    row_id INTEGER,
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_logs (action_type, table_name, row_id) VALUES ('INSERT', 'employees', 1);
INSERT INTO audit_logs (action_type, table_name, row_id) VALUES ('INSERT', 'projects', 1);
INSERT INTO audit_logs (action_type, table_name, row_id) VALUES ('UPDATE', 'departments', 1);
INSERT INTO audit_logs (action_type, table_name, row_id) VALUES ('INSERT', 'tasks', 1);
INSERT INTO audit_logs (action_type, table_name, row_id) VALUES ('INSERT', 'task_comments', 1);

GRANT SELECT ON audit_logs TO project_manager;