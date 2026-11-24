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
    code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours FLOAT,
    actual_hours FLOAT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    commenter_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO manager_user;

INSERT INTO departments (name, code, location, budget_limit) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, location, budget_limit) VALUES ('Human Resources', 'HR', 'Building B', 100000.00);
INSERT INTO departments (name, code, location, budget_limit) VALUES ('Marketing', 'MKT', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', 2, 60000);

INSERT INTO projects (title, description, start_date, manager_id, priority) VALUES ('Cloud Migration', 'Migrate all local servers to AWS', '2023-01-01', 1, 5);
INSERT INTO projects (title, description, start_date, manager_id, priority) VALUES ('Employee Wellness', 'Launch gym subsidy program', '2023-02-01', 3, 2);

INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup VPC', 1, '2023-03-01', 40.0);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Database Backup', 2, '2023-03-15', 20.0);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (2, 'Gym Site Visits', 3, '2023-04-01', 10.0);

INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (1, 'VPC configuration is underway.', 1);
INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (1, 'Still waiting for subnet allocation.', 2);

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'DBA');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Coordinator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE tasks ADD COLUMN severity INTEGER DEFAULT 1;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;

UPDATE projects SET status = 'in-progress' WHERE id = 1;
UPDATE projects SET status = 'planned' WHERE id = 2;

UPDATE tasks SET severity = 3 WHERE id = 1;
UPDATE tasks SET severity = 2 WHERE id = 2;

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('INSERT', 'departments', 1);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('INSERT', 'departments', 2);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('INSERT', 'departments', 3);

CREATE TABLE system_config (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255)
);

INSERT INTO system_config (config_key, config_value) VALUES ('version', '1.0.0');
INSERT INTO system_config (config_key, config_value) VALUES ('environment', 'production');
INSERT INTO system_config (config_key, config_value) VALUES ('max_connections', '100');

CREATE TABLE feature_toggles (
    feature_name VARCHAR(100) PRIMARY KEY,
    is_enabled BOOLEAN DEFAULT FALSE
);

INSERT INTO feature_toggles (feature_name, is_enabled) VALUES ('enable_reporting', TRUE);
INSERT INTO feature_toggles (feature_name, is_enabled) VALUES ('enable_audit', TRUE);
INSERT INTO feature_toggles (feature_name, is_enabled) VALUES ('beta_dashboard', FALSE);

CREATE TABLE resource_allocations (
    id SERIAL PRIMARY KEY,
    resource_id INTEGER,
    project_id INTEGER REFERENCES projects(id),
    allocated_quantity INTEGER
);

INSERT INTO resource_allocations (resource_id, project_id, allocated_quantity) VALUES (101, 1, 5);
INSERT INTO resource_allocations (resource_id, project_id, allocated_quantity) VALUES (102, 1, 2);
INSERT INTO resource_allocations (resource_id, project_id, allocated_quantity) VALUES (201, 2, 1)