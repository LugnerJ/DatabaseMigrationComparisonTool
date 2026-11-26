DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS settings;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    rank_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    performed_by VARCHAR(100),
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE settings (
    key VARCHAR(100) PRIMARY KEY,
    value VARCHAR(255),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO admin_user;
GRANT SELECT ON audit_logs TO admin_user;
GRANT SELECT ON settings TO admin_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Robert', 'Brown', 'robert.brown@corp.com', 1, 95000);

INSERT INTO projects (title, description, budget, status) VALUES ('Database Migration', 'Migrating to Postgres 16', 50000.00, 'active');
INSERT INTO projects (title, description, budget, status) VALUES ('Security Audit', 'Reviewing system permissions', 20000.00, 'planned');

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 3, 'Backend Developer');

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Data Mapping', 2, 80);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Validation', 3, 20);

INSERT INTO settings (key, value) VALUES ('maintenance_mode', 'false');
INSERT INTO settings (key, value) VALUES ('version', '1.0.0');
INSERT INTO settings (key, value) VALUES ('max_connections', '100');

INSERT INTO audit_logs (table_name, operation, performed_by) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation, performed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation, performed_by) VALUES ('projects', 'INSERT', 'admin');

ALTER TABLE departments ADD COLUMN description VARCHAR(1000);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE audit_logs ADD COLUMN severity VARCHAR(20) DEFAULT 'info';
ALTER TABLE settings ADD COLUMN description VARCHAR(500);

UPDATE departments SET description = 'All engineering related teams' WHERE code = 'ENG';
UPDATE departments SET description = 'Human Resources and recruitment' WHERE code = 'HR';
UPDATE departments SET description = 'Financial operations' WHERE code = 'FIN';

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;

UPDATE projects SET priority_level = 5 WHERE title = 'Database Migration';
UPDATE projects SET priority_level = 3 WHERE title = 'Security Audit';

UPDATE project_tasks SET due_date = '2024-12-31' WHERE task_name = 'Schema Design';
UPDATE project_tasks SET due_date = '2025-01-15' WHERE task_name = 'Data Mapping';
UPDATE project_tasks SET due_date = '2025-02-01' WHERE task_name = 'Validation';

UPDATE audit_logs SET severity = 'high' WHERE operation = 'DELETE';
UPDATE audit_logs SET severity = 'medium' WHERE operation = 'UPDATE';

UPDATE settings SET description = 'Enable or disable maintenance mode' WHERE key = 'maintenance_mode';
UPDATE settings SET description = 'Current version of the application' WHERE key = 'version';
UPDATE settings SET description = 'Maximum allowed database connections' WHERE key = 'max_connections'