DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_metadata;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE company_metadata (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) NOT NULL,
    key_value TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    internal_code CHAR(10)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    location VARCHAR(200),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE company_metadata TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_members TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO admin_user;

GRANT SELECT ON TABLE company_metadata TO analyst_user;
GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE project_members TO analyst_user;
GRANT SELECT ON TABLE project_tasks TO analyst_user;

INSERT INTO company_metadata (key_name, key_value) VALUES ('version', '1.0.0');
INSERT INTO company_metadata (key_name, key_value) VALUES ('environment', 'production');
INSERT INTO company_metadata (key_name, key_value) VALUES ('db_engine', 'postgresql');

INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-01', 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-05-15', 72000.00);

INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Floor 1');
INSERT INTO departments (dept_name, location) VALUES ('Sales', 'Floor 2');

INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Migration Alpha', '2023-01-01', 50000.00, 'active');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('System Beta', '2023-06-01', 75000.00, 'planning');

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Setup Database', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Write Queries', 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE company_metadata ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employees RENAME COLUMN internal_code TO staff_ref;
ALTER TABLE departments RENAME COLUMN dept_name TO name;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE project_tasks RENAME COLUMN task_name TO summary;
ALTER TABLE company_metadata RENAME COLUMN key_name TO prop_key;
ALTER TABLE company_metadata RENAME COLUMN key_value TO prop_val;

UPDATE company_metadata SET category = 'system' WHERE prop_key = 'version';
UPDATE company_metadata SET category = 'config' WHERE prop_key = 'environment';

INSERT INTO company_metadata (prop_key, prop_val, category) VALUES ('timezone', 'UTC', 'config');
INSERT INTO company_metadata (prop_key, prop_val, category) VALUES ('backup_enabled', 'true', 'system');
INSERT INTO company_metadata (prop_key, prop_val, category) VALUES ('log_level', 'debug', 'system');
INSERT INTO company_metadata (prop_key, prop_val, category) VALUES ('retry_attempts', '3', 'config');
INSERT INTO company_metadata (prop_key, prop_val, category) VALUES ('maintenance_mode', 'false', 'system');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, staff_ref) VALUES ('Charlie', 'Davis', 'charlie@company.com', '2022-02-10', 65000.00, 'CD001');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, staff_ref) VALUES ('Dana', 'Miller', 'dana@company.com', '2023-03-20', 95000.00, 'DM002');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, staff_ref) VALUES ('Eve', 'Wilson', 'eve@company.com', '2023-04-12', 55000.00, 'EW003');

INSERT INTO departments (name, location, budget_limit) VALUES ('HR', 'Floor 3', 500000.00);
INSERT INTO departments (name, location, budget_limit) VALUES ('Marketing', 'Floor 4', 750000.00);

INSERT INTO projects (title, start_date, budget, status, description) VALUES ('Cloud Shift', '2023-09-01', 200000.00, 'planning', 'Migrate to AWS');
INSERT INTO projects (title, start_date, budget, status, description) VALUES ('Website Redesign', '2023-10-01', 150000.00, 'active', 'Modernize UI');

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 3, 'Project Lead');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 4, 'Analyst');

INSERT INTO project_tasks (project_id, assigned_to, summary, priority, estimated_hours) VALUES (2, 3, 'Market Research', 1, 40);
INSERT INTO project_tasks (project_id, assigned_to, summary, priority, estimated_hours) VALUES (2, 4, 'Competitor Analysis', 2, 80);

ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

INSERT INTO company_metadata (prop_key, prop_val, category) VALUES ('schema_version', '1.1.0', 'system');
INSERT INTO company_metadata (prop_key, prop_val, category) VALUES ('db_owner', 'admin_user', 'system');