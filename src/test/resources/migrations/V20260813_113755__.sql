DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    deadline DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER,
    status TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    commenter_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO projects (project_name, start_date, deadline, manager_id, priority) VALUES ('Migration Project', '2023-01-01', '2024-12-31', 1, 1);
INSERT INTO tasks (project_id, description, assigned_to, estimated_hours) VALUES (1, 'Refactor DB schema', 2, 40);
INSERT INTO tasks (project_id, description, assigned_to, estimated_hours) VALUES (1, 'Update documentation', 1, 20);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Manager');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Lead Developer');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 2, 'Started working on the refactor.');

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE projects SET internal_code = 'PROJ-001' WHERE id = 1;
UPDATE tasks SET severity_level = 3 WHERE id = 1;
UPDATE departments SET contact_email = 'hr@company.com' WHERE name = 'Human Resources';
UPDATE task_comments SET is_flagged = FALSE WHERE id = 1;

INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building C', 200000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 3, 75000);
INSERT INTO projects (project_name, start_date, deadline, manager_id, priority) VALUES ('Audit', '2023-06-01', '2023-12-01', 3, 2);
INSERT INTO tasks (project_id, description, assigned_to, estimated_hours, severity_level) VALUES (2, 'Review logs', 3, 10, 2);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Auditor');

CREATE TABLE backup_logs (log_id SERIAL PRIMARY KEY, event_desc TEXT, log_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP);
INSERT INTO backup_logs (event_desc) VALUES ('Migration completed');
INSERT INTO backup_logs (event_desc) VALUES ('Tables created');
INSERT INTO backup_logs (event_desc) VALUES ('Users granted permissions');

ALTER TABLE departments ADD COLUMN region_code TEXT;
ALTER TABLE employees ADD COLUMN department_rank INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_by_id INTEGER;

UPDATE departments SET region_code = 'US-EAST' WHERE id = 1;
UPDATE employees SET department_rank = 1 WHERE id = 1;
UPDATE projects SET budget_estimate = 50000.00 WHERE id = 1;
UPDATE tasks SET created_by_id = 1 WHERE id = 1;
UPDATE task_comments SET edited_by_id = 2 WHERE id = 1;

DROP TABLE backup_logs;
CREATE TABLE system_audit (audit_id SERIAL PRIMARY KEY, action_name TEXT, user_name TEXT, recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP);
INSERT INTO system_audit (action_name, user_name) VALUES ('Initialize', 'admin');
INSERT INTO system_audit (action_name, user_name) VALUES ('Load Data', 'admin');
INSERT INTO system_audit (action_name, user_name) VALUES ('Schema Change', 'admin');