DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS worker_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_title VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER worker_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT developer_role TO worker_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);

INSERT INTO projects (project_name, description, status) VALUES ('Database Migration', 'Migrate to PostgreSQL 16', 'In Progress');

INSERT INTO tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Setup Schema', 1);
INSERT INTO tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Data Import', 2);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Schema initial setup completed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Importing sample data now.');

INSERT INTO project_assignments (project_id, employee_id, role_title) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_title) VALUES (1, 2, 'Data Analyst');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocked_by_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);

INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000, '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Diana', 'Prince', 'diana@company.com', 1, 120000, '555-0102');
INSERT INTO projects (project_name, description, status, complexity_level) VALUES ('Cloud Integration', 'Move services to cloud', 'Planned', 5);
INSERT INTO tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (2, 1, 'Define Infrastructure', 1, 40);
INSERT INTO project_assignments (project_id, employee_id, role_title) VALUES (2, 2, 'DevOps Engineer');

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE tasks SET completed = TRUE WHERE id = 1;
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE task_comments SET is_flagged = TRUE WHERE id = 1;

ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE projects RENAME TO company_projects;
ALTER TABLE tasks RENAME TO project_tasks;
ALTER TABLE task_comments RENAME TO task_feedback;
ALTER TABLE project_assignments RENAME TO staff_project_mapping;