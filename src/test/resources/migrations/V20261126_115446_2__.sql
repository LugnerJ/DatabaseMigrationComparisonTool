DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2023-01-10', 85000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', '2023-02-15', 92000.00);
INSERT INTO projects (department_id, title, start_date, status, priority) VALUES (1, 'Migration to Cloud', '2024-01-01', 'In Progress', 2);
INSERT INTO tasks (project_id, assigned_to, task_name, description, completion_percentage) VALUES (1, 1, 'Database Schema Setup', 'Define tables and indexes', 100);
INSERT INTO tasks (project_id, assigned_to, task_name, description, completion_percentage) VALUES (1, 2, 'Data Migration', 'Migrate existing records', 50);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Initial schema design completed.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Data Architect');

INSERT INTO departments (name, budget, location) VALUES ('Sales', 150000.00, 'Building C');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Alice', 'Brown', 'alice.brown@example.com', '2023-03-01', 70000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Bob', 'White', 'bob.white@example.com', '2023-03-05', 72000.00);
INSERT INTO projects (department_id, title, start_date, status, priority) VALUES (3, 'Q1 Sales Campaign', '2024-03-01', 'Planned', 1);
INSERT INTO tasks (project_id, assigned_to, task_name, description, completion_percentage) VALUES (2, 3, 'Create Leads', 'Find new prospects', 0);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (3, 3, 'Starting lead generation.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Sales Manager');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'Low';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 1;
UPDATE projects SET version_number = 2 WHERE project_id = 1;
UPDATE tasks SET severity_level = 'High' WHERE task_id = 1;
UPDATE departments SET internal_code = 'ENG01' WHERE department_id = 1;
UPDATE task_comments SET is_flagged = TRUE WHERE comment_id = 1;
UPDATE project_assignments SET is_active = FALSE WHERE assignment_id = 1;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('HR', 80000.00, 'Building D', 'HR01');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, middle_name) VALUES (4, 'Eve', 'Davis', 'eve.davis@example.com', '2023-06-01', 65000.00, 'Ann');
INSERT INTO projects (department_id, title, start_date, status, priority, version_number) VALUES (4, 'Employee Training', '2024-04-01', 'Planned', 1, 1);
INSERT INTO tasks (project_id, assigned_to, task_name, description, completion_percentage, severity_level) VALUES (3, 5, 'Update Policies', 'Review HR handbook', 0, 'Medium');
INSERT INTO task_comments (task_id, employee_id, comment_text, is_flagged) VALUES (4, 5, 'Need approval from management', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_active) VALUES (3, 5, 'HR Coordinator', TRUE)