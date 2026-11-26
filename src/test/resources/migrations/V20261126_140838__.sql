DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE junior_dev_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_metadata (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) UNIQUE NOT NULL,
    key_value TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_departments (
    emp_id INTEGER REFERENCES employees(emp_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (emp_id, dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'pending'
);

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 2000000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 85000);
INSERT INTO projects (project_name, priority_level) VALUES ('Cloud Migration', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (1, 1, 'Configure VPC', 20);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT junior_dev_user TO developer_role;

ALTER TABLE employees ADD COLUMN department_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN seniority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN project_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE company_metadata ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Remote';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'new';

INSERT INTO company_metadata (key_name, key_value) VALUES ('db_version', '1.0.0');
INSERT INTO company_metadata (key_name, key_value) VALUES ('environment', 'production');
INSERT INTO company_metadata (key_name, key_value) VALUES ('max_connections', '100');
INSERT INTO company_metadata (key_name, key_value) VALUES ('maintenance_mode', 'false');
INSERT INTO company_metadata (key_name, key_value) VALUES ('audit_enabled', 'true');
INSERT INTO company_metadata (key_name, key_value) VALUES ('cluster_name', 'main_cluster');
INSERT INTO company_metadata (key_name, key_value) VALUES ('region', 'us-east-1');
INSERT INTO company_metadata (key_name, key_value) VALUES ('storage_limit', '1000GB');
INSERT INTO company_metadata (key_name, key_value) VALUES ('enable_cache', 'true');
INSERT INTO company_metadata (key_name, key_value) VALUES ('security_level', 'high');

UPDATE employees SET seniority_level = 2 WHERE salary > 90000;
UPDATE project_tasks SET status = 'in-progress' WHERE estimated_hours > 10;
UPDATE departments SET budget = budget * 1.10 WHERE location = 'New York';
UPDATE projects SET project_manager = 'John Doe' WHERE project_id = 1;
UPDATE company_metadata SET key_value = '1.1.0' WHERE key_name = 'db_version';

ALTER TABLE employees RENAME TO staff;
ALTER TABLE staff RENAME COLUMN email TO contact_email;
ALTER TABLE departments RENAME TO corporate_units;
ALTER TABLE corporate_units RENAME COLUMN dept_name TO unit_name;
ALTER TABLE projects RENAME TO initiative_list;
ALTER TABLE initiative_list RENAME COLUMN project_name TO initiative_name;
ALTER TABLE project_tasks RENAME TO task_registry;
ALTER TABLE task_registry RENAME COLUMN task_description TO description;
ALTER TABLE staff RENAME COLUMN first_name TO given_name;
ALTER TABLE staff RENAME COLUMN last_name TO family_name;