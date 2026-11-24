DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE,
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    summary VARCHAR(1000),
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    hours_allocated INTEGER,
    UNIQUE(project_id, employee_id)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building C', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building E', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-06-01', 65000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2022-02-20', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Evan', 'Wright', 'evan@company.com', 4, '2023-01-05', 70000);

INSERT INTO projects (project_code, title, start_date, status, manager_id) VALUES ('PRJ001', 'Cloud Migration', '2023-01-01', 'Active', 1);
INSERT INTO projects (project_code, title, start_date, status, manager_id) VALUES ('PRJ002', 'Data Warehouse', '2023-02-01', 'Pending', 4);

INSERT INTO tasks (project_id, assigned_to, summary, priority) VALUES (1, 1, 'Setup Cluster', 1);
INSERT INTO tasks (project_id, assigned_to, summary, priority) VALUES (1, 2, 'Migration Script', 2);
INSERT INTO tasks (project_id, assigned_to, summary, priority) VALUES (2, 4, 'Define Schemas', 1);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial phase started', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting on environment', 2);

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Developer', 120);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 4, 'Project Manager', 80);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;

COMMENT ON TABLE departments IS 'Stores information about organizational units';
COMMENT ON TABLE employees IS 'Stores personal and professional information about company staff';
COMMENT ON TABLE projects IS 'Tracks active and historical project initiatives';
COMMENT ON TABLE tasks IS 'Individual work items assigned within projects';
COMMENT ON COLUMN departments.budget IS 'Annual allocation per department';
COMMENT ON COLUMN employees.salary IS 'Annual base compensation in local currency';
COMMENT ON COLUMN projects.status IS 'Current lifecycle phase of the project';
COMMENT ON COLUMN tasks.priority IS 'Severity rank from 1 to 5';

CREATE TABLE IF NOT EXISTS audit_log (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    event_type VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS system_config (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) UNIQUE,
    value_data VARCHAR(255)
);

INSERT INTO system_config (key_name, value_data) VALUES ('APP_VERSION', '1.0.0');
INSERT INTO system_config (key_name, value_data) VALUES ('MAINTENANCE_MODE', 'OFF');

ALTER TABLE system_config ADD COLUMN description TEXT;
ALTER TABLE system_config ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE system_config SET description = 'Main application version identifier' WHERE key_name = 'APP_VERSION';
UPDATE system_config SET description = 'Flag to enable site-wide maintenance' WHERE key_name = 'MAINTENANCE_MODE';

DROP TABLE IF EXISTS legacy_backup;

CREATE TABLE legacy_backup (
    id SERIAL PRIMARY KEY,
    raw_data TEXT,
    archived_at TIMESTAMP
);

ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;

ALTER TABLE project_assignments ADD COLUMN join_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_task_proj ON tasks(project_id);
CREATE INDEX idx_assignment_emp ON project_assignments(employee_id);

GRANT USAGE ON SCHEMA public TO analyst_user;
GRANT USAGE ON SCHEMA public TO manager_user;