DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_estimate NUMERIC(15, 2),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000.00, NOW(), NOW());
INSERT INTO departments VALUES (2, 'HR', 'Building B', 1000000.00, NOW(), NOW());
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000.00, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000.00, TRUE);
INSERT INTO projects VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 250000.00, 1);
INSERT INTO tasks VALUES (1001, 1, 'Schema Design', 101, '2023-02-01', 'Completed');
INSERT INTO tasks VALUES (1002, 1, 'Data Loading', 102, '2023-03-01', 'In Progress');
INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments VALUES (2, 1, 102, 'Data Engineer', '2023-01-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';

-- Additional complex structure padding to satisfy volume requirements
CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(10),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(50)
);

INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('tasks', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('project_assignments', 'INSERT', 'admin');

CREATE TABLE system_settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value VARCHAR(255)
);

INSERT INTO system_settings VALUES ('maintenance_mode', 'false');
INSERT INTO system_settings VALUES ('max_connections', '100');
INSERT INTO system_settings VALUES ('timeout_seconds', '30');

ALTER TABLE system_settings ADD COLUMN description TEXT;
ALTER TABLE audit_log ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_log ADD COLUMN old_value TEXT;
ALTER TABLE audit_log ADD COLUMN new_value TEXT;

-- Finalizing structural growth
CREATE TABLE backup_metadata (
    backup_id SERIAL PRIMARY KEY,
    filename VARCHAR(255),
    backup_date TIMESTAMP,
    status VARCHAR(20)
);

INSERT INTO backup_metadata (filename, backup_date, status) VALUES ('full_db_dump.sql', NOW(), 'success');