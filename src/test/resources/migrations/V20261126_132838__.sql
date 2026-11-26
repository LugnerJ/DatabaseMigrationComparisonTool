DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000);

INSERT INTO projects (title, start_date, end_date, priority, owner_id) 
VALUES ('Cloud Migration', '2023-06-01', '2024-06-01', 1, 1);
INSERT INTO projects (title, start_date, end_date, priority, owner_id) 
VALUES ('Mobile App Redesign', '2023-09-01', '2024-03-01', 2, 2);

INSERT INTO tasks (project_id, title, description, status, due_date, estimated_hours) 
VALUES (1, 'Refactor DB', 'Change schema to support multi-tenant', 'IN_PROGRESS', '2023-12-01', 40);
INSERT INTO tasks (project_id, title, description, status, due_date, estimated_hours) 
VALUES (1, 'Optimize Queries', 'Index scan improvements', 'TODO', '2023-12-15', 20);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting this now.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Let me know if you need help.');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Contributor');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;

UPDATE employees SET middle_name = 'Middle' WHERE id = 1;
UPDATE projects SET category = 'Infrastructure' WHERE id = 1;
UPDATE tasks SET difficulty_level = 5 WHERE id = 1;
UPDATE departments SET manager_id = 1 WHERE id = 1;

ALTER TABLE employees ALTER COLUMN salary TYPE BIGINT;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'OPEN';
ALTER TABLE task_comments ALTER COLUMN content SET NOT NULL;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Office';

-- Ensuring size and growth
ALTER TABLE employees ALTER COLUMN email TYPE VARCHAR(320);
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);

-- Finalizing infrastructure
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE employees RENAME TO company_employees;
ALTER TABLE projects RENAME TO company_projects;
ALTER TABLE tasks RENAME TO company_tasks;
ALTER TABLE task_comments RENAME TO company_task_comments;
ALTER TABLE project_assignments RENAME TO company_project_assignments;