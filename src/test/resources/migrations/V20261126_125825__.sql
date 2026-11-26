DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_metadata;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE company_metadata (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) NOT NULL,
    key_value TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    version_number INTEGER DEFAULT 1
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(50),
    budget_limit NUMERIC(15, 2),
    created_date DATE DEFAULT CURRENT_DATE,
    manager_id INTEGER
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(proj_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON company_metadata TO developer_role;
GRANT SELECT, INSERT ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON employees TO intern_user;

INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Engineering', 'NYC', 500000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Marketing', 'LA', 250000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Sales', 'SF', 300000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('HR', 'CHI', 100000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('IT', 'NYC', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 92000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Alice', 'Brown', 'alice.b@corp.com', '2021-03-10', 70000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Bob', 'White', 'bob.w@corp.com', '2022-07-01', 65000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Charlie', 'Green', 'charlie.g@corp.com', '2018-11-12', 95000, 5);

INSERT INTO projects (proj_name, start_date, end_date, priority_level, budget_allocated, department_id) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 5, 50000.00, 1);
INSERT INTO projects (proj_name, start_date, end_date, priority_level, budget_allocated, department_id) VALUES ('Q4 Marketing', '2023-10-01', '2023-12-31', 3, 25000.00, 2);
INSERT INTO projects (proj_name, start_date, end_date, priority_level, budget_allocated, department_id) VALUES ('Internal Portal', '2023-06-01', '2024-06-01', 4, 75000.00, 5);

INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Schema Creation', 'Define tables and relations', 1, '2023-02-01', 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Data Import', 'Load legacy data', 2, '2023-03-01', 40);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (2, 'Ad Campaign', 'Run social media ads', 3, '2023-11-01', 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (3, 'UI Design', 'Design landing page', 5, '2023-08-01', 30);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (3, 'API Integration', 'Connect backend services', 1, '2023-10-01', 50);

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 3, 'Marketing Lead');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 5, 'System Architect');

INSERT INTO company_metadata (key_name, key_value) VALUES ('version', '1.0.0');
INSERT INTO company_metadata (key_name, key_value) VALUES ('environment', 'production');
INSERT INTO company_metadata (key_name, key_value) VALUES ('region', 'us-east-1');
INSERT INTO company_metadata (key_name, key_value) VALUES ('owner', 'Engineering');
INSERT INTO company_metadata (key_name, key_value) VALUES ('contact', 'admin@corp.com');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;

UPDATE employees SET middle_name = 'X' WHERE emp_id = 1;
UPDATE employees SET middle_name = 'Y' WHERE emp_id = 2;
UPDATE employees SET status = 'active' WHERE emp_id > 0;
UPDATE projects SET status = 'in-progress' WHERE proj_id > 0;
UPDATE project_tasks SET priority_value = 1 WHERE task_id > 0;

INSERT INTO company_metadata (key_name, key_value) VALUES ('patch', '2023.10.12');
INSERT INTO company_metadata (key_name, key_value) VALUES ('max_connections', '100');
INSERT INTO company_metadata (key_name, key_value) VALUES ('timeout', '30');
INSERT INTO company_metadata (key_name, key_value) VALUES ('debug_mode', 'false');
INSERT INTO company_metadata (key_name, key_value) VALUES ('feature_flag_x', 'enabled');

GRANT ALL PRIVILEGES ON TABLE company_metadata TO manager_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO developer_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO intern_user;

INSERT INTO company_metadata (key_name, key_value) VALUES ('log_level', 'info');
INSERT INTO company_metadata (key_name, key_value) VALUES ('cache_enabled', 'true');
INSERT INTO company_metadata (key_name, key_value) VALUES ('retry_limit', '3');
INSERT INTO company_metadata (key_name, key_value) VALUES ('backup_path', '/mnt/backups');
INSERT INTO company_metadata (key_name, key_value) VALUES ('instance_id', 'i-0a1b2c3d4e5f6g7h');

ALTER TABLE company_metadata ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN head_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(20) DEFAULT 'full-time';

UPDATE company_metadata SET last_updated_by = 'system_admin' WHERE id > 0;
UPDATE departments SET head_count = 10 WHERE dept_id > 0;
UPDATE projects SET category = 'Internal' WHERE proj_id > 0;
UPDATE employees SET employee_type = 'contractor' WHERE emp_id = 4;
UPDATE employees SET employee_type = 'full-time' WHERE emp_id IN (1, 2, 3, 5);

INSERT INTO company_metadata (key_name, key_value) VALUES ('timezone', 'UTC');
INSERT INTO company_metadata (key_name, key_value) VALUES ('language', 'en-US');
INSERT INTO company_metadata (key_name, key_value) VALUES ('theme', 'dark');
INSERT INTO company_metadata (key_name, key_value) VALUES ('notifications', 'enabled');
INSERT INTO company_metadata (key_name, key_value) VALUES ('maintenance', 'false')