DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    employee_id INTEGER PRIMARY KEY REFERENCES employees(id),
    bio TEXT,
    skills TEXT,
    emergency_contact VARCHAR(255),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    due_date DATE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_body TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

GRANT ALL PRIVILEGES ON departments TO manager_user;
GRANT ALL PRIVILEGES ON employees TO manager_user;
GRANT ALL PRIVILEGES ON projects TO manager_user;
GRANT ALL PRIVILEGES ON tasks TO manager_user;
GRANT ALL PRIVILEGES ON task_comments TO manager_user;
GRANT ALL PRIVILEGES ON project_assignments TO manager_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (username, email, department_id) VALUES ('jdoe', 'jdoe@example.com', 1);
INSERT INTO employees (username, email, department_id) VALUES ('asmith', 'asmith@example.com', 1);
INSERT INTO projects (title, start_date, priority_level) VALUES ('Cloud Migration', '2023-01-01', 5);
INSERT INTO tasks (project_id, assigned_to, task_name) VALUES (1, 1, 'Database Schema Setup');
INSERT INTO tasks (project_id, assigned_to, task_name) VALUES (1, 2, 'Migration Scripting');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;

INSERT INTO task_comments (task_id, comment_body) VALUES (1, 'Initial schema definition complete.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('INSERT', 'employees', 1);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('INSERT', 'employees', 2);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('INSERT', 'projects', 1);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('INSERT', 'tasks', 1);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('INSERT', 'tasks', 2);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);

UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR-01' WHERE name = 'HR';
UPDATE employees SET office_room = '101' WHERE username = 'jdoe';
UPDATE tasks SET estimated_hours = 40 WHERE task_name = 'Database Schema Setup';
UPDATE projects SET budget_allocated = 50000.00 WHERE title = 'Cloud Migration';

CREATE TABLE training_sessions (
    id SERIAL PRIMARY KEY,
    session_name VARCHAR(255),
    trainer_name VARCHAR(255),
    scheduled_date DATE
);

INSERT INTO training_sessions (session_name, trainer_name, scheduled_date) VALUES ('Postgres Tuning', 'Dr. Smith', '2024-05-15');
INSERT INTO training_sessions (session_name, trainer_name, scheduled_date) VALUES ('Leadership', 'Jane Doe', '2024-06-01');

ALTER TABLE training_sessions ADD COLUMN cost NUMERIC(10, 2);
ALTER TABLE training_sessions ADD COLUMN is_mandatory BOOLEAN DEFAULT FALSE;

UPDATE training_sessions SET cost = 500.00, is_mandatory = TRUE WHERE session_name = 'Postgres Tuning';
UPDATE training_sessions SET cost = 250.00, is_mandatory = FALSE WHERE session_name = 'Leadership';

CREATE TABLE company_assets (
    id SERIAL PRIMARY KEY,
    asset_name VARCHAR(255),
    purchase_date DATE,
    owner_id INTEGER REFERENCES employees(id)
);

INSERT INTO company_assets (asset_name, purchase_date, owner_id) VALUES ('Laptop M1', '2023-01-10', 1);
INSERT INTO company_assets (asset_name, purchase_date, owner_id) VALUES ('Monitor 4K', '2023-02-15', 2);

ALTER TABLE company_assets ADD COLUMN serial_number VARCHAR(100);
UPDATE company_assets SET serial_number = 'SN-1001' WHERE asset_name = 'Laptop M1';
UPDATE company_assets SET serial_number = 'SN-2002' WHERE asset_name = 'Monitor 4K';

GRANT SELECT ON company_assets TO analyst_user;
GRANT ALL PRIVILEGES ON company_assets TO manager_user;
GRANT SELECT ON training_sessions TO analyst_user;
GRANT ALL PRIVILEGES ON training_sessions TO manager_user;