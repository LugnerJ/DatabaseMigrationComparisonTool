DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    entity_name VARCHAR(100),
    entity_id INTEGER,
    performed_by INTEGER REFERENCES employees(id),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON audit_logs TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON audit_logs TO analyst_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Research', 400000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 88000, '2021-03-22');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 72000, '2019-11-05');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 78000, '2022-07-01');

INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Web Redesign', '2023-05-01', '2023-10-01', 2, 'Planning');

INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup Servers', 'Provision AWS infrastructure', 1, 1);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Database Migration', 'Migrate production data', 1, 2);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'Design Mockups', 'Create new UI layouts', 2, 3);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial setup complete.', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Facing issues with schema mapping.', 2);

INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by) VALUES ('INSERT', 'employees', 1, 1);
INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by) VALUES ('INSERT', 'projects', 1, 1);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Database Admin');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Lead Designer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT 'N/A';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Office';
ALTER TABLE task_comments ALTER COLUMN is_edited SET DEFAULT FALSE;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE projects SET budget_limit = 50000.00 WHERE id = 1;
UPDATE tasks SET estimated_hours = 40, actual_hours = 20 WHERE id = 1;
UPDATE departments SET location = 'Building A' WHERE id = 1;
UPDATE audit_logs SET severity_level = 2 WHERE id = 1;

ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN salary TO base_salary;
ALTER TABLE projects RENAME TO initiative_projects;
ALTER TABLE initiative_projects RENAME COLUMN name TO project_title;
ALTER TABLE tasks RENAME TO work_tasks;
ALTER TABLE work_tasks RENAME COLUMN title TO task_name;
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE company_departments RENAME COLUMN name TO department_name;
ALTER TABLE task_comments RENAME TO activity_feed;
ALTER TABLE activity_feed RENAME COLUMN comment_text TO feed_message;
ALTER TABLE project_assignments RENAME TO team_roster;
ALTER TABLE team_roster RENAME COLUMN role_description TO member_role;
ALTER TABLE audit_logs RENAME TO system_history;
ALTER TABLE system_history RENAME COLUMN event_type TO action_performed;