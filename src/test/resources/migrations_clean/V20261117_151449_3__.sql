DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_metadata;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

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
    department_id INTEGER
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    joined_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;

INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (dept_name, budget, location) VALUES ('Finance', 200000.00, 'Building C');
INSERT INTO departments (dept_name, budget, location) VALUES ('Operations', 300000.00, 'Building D');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 250000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 75000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2019-05-22', 82000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Brown', 'alice.b@company.com', '2021-03-10', 68000.00, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'White', 'bob.white@company.com', '2018-11-30', 95000.00, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Black', 'charlie.b@company.com', '2022-07-01', 60000.00, 4);

INSERT INTO projects (project_name, start_date, end_date, budget_allocated, manager_id, status) VALUES ('Alpha Migration', '2023-01-01', '2023-12-31', 100000.00, 1, 'in-progress');
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, manager_id, status) VALUES ('Beta Security', '2023-02-01', '2023-08-01', 50000.00, 2, 'planned');
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, manager_id, status) VALUES ('Gamma Analytics', '2023-03-01', '2024-03-01', 75000.00, 4, 'in-progress');

INSERT INTO project_tasks (project_id, task_description, priority_level, assigned_to, deadline, completed) VALUES (1, 'Initial Schema Design', 1, 1, '2023-02-01', TRUE);
INSERT INTO project_tasks (project_id, task_description, priority_level, assigned_to, deadline, completed) VALUES (1, 'Migration Scripting', 2, 2, '2023-04-01', FALSE);
INSERT INTO project_tasks (project_id, task_description, priority_level, assigned_to, deadline, completed) VALUES (2, 'Security Audit', 1, 1, '2023-05-01', FALSE);
INSERT INTO project_tasks (project_id, task_description, priority_level, assigned_to, deadline, completed) VALUES (3, 'Data Extraction', 3, 5, '2023-06-01', FALSE);
INSERT INTO project_tasks (project_id, task_description, priority_level, assigned_to, deadline, completed) VALUES (3, 'Reporting Module', 2, 5, '2023-09-01', FALSE);

INSERT INTO company_metadata (key_name, key_value) VALUES ('version', '1.0.0');
INSERT INTO company_metadata (key_name, key_value) VALUES ('env', 'production');
INSERT INTO company_metadata (key_name, key_value) VALUES ('region', 'us-east-1');
INSERT INTO company_metadata (key_name, key_value) VALUES ('maintenance_window', 'sunday-02:00');
INSERT INTO company_metadata (key_name, key_value) VALUES ('support_email', 'admin@company.com');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE company_metadata ADD COLUMN last_updated_by VARCHAR(50);

UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE projects SET priority_score = 10 WHERE project_id = 1;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE company_metadata SET last_updated_by = 'admin_user' WHERE id = 1;

INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (2, 1, 'Consultant');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (3, 5, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (3, 4, 'Manager');

UPDATE projects SET budget_allocated = budget_allocated * 1.10 WHERE status = 'in-progress';
UPDATE employees SET salary = salary + 5000 WHERE hire_date < '2020-01-01';
UPDATE project_tasks SET priority_level = 1 WHERE priority_level > 3;
UPDATE departments SET budget = budget * 0.95 WHERE dept_name = 'Marketing';
UPDATE company_metadata SET key_value = '1.0.1' WHERE key_name = 'version';

ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE projects RENAME TO project_registry;
ALTER TABLE departments RENAME TO department_data;
ALTER TABLE project_tasks RENAME TO project_task_list;
ALTER TABLE company_metadata RENAME TO system_config;

INSERT INTO system_config (key_name, key_value, last_updated_by) VALUES ('max_connections', '100', 'system');
INSERT INTO system_config (key_name, key_value, last_updated_by) VALUES ('log_level', 'info', 'system');
INSERT INTO system_config (key_name, key_value, last_updated_by) VALUES ('timeout', '30s', 'system');
INSERT INTO system_config (key_name, key_value, last_updated_by) VALUES ('retries', '3', 'system');
INSERT INTO system_config (key_name, key_value, last_updated_by) VALUES ('failover', 'enabled', 'system');

UPDATE staff_directory SET is_active = FALSE WHERE salary < 65000;
UPDATE project_registry SET status = 'completed' WHERE end_date < '2023-01-01';
UPDATE project_task_list SET completed = TRUE WHERE deadline < '2023-03-01';
UPDATE department_data SET location = 'Remote' WHERE dept_name = 'Operations';
UPDATE system_config SET key_value = 'debug' WHERE key_name = 'log_level';

ALTER TABLE staff_directory ADD COLUMN address TEXT;
ALTER TABLE project_registry ADD COLUMN owner_id INTEGER;
ALTER TABLE department_data ADD COLUMN head_of_dept INTEGER;
ALTER TABLE project_task_list ADD COLUMN complexity_points INTEGER;
ALTER TABLE system_config ADD COLUMN category VARCHAR(50);

INSERT INTO system_config (key_name, key_value, last_updated_by, category) VALUES ('timezone', 'UTC', 'admin', 'core');
INSERT INTO system_config (key_name, key_value, last_updated_by, category) VALUES ('cache_size', '2048', 'admin', 'performance');
INSERT INTO system_config (key_name, key_value, last_updated_by, category) VALUES ('ssl_mode', 'required', 'admin', 'security');
INSERT INTO system_config (key_name, key_value, last_updated_by, category) VALUES ('token_ttl', '3600', 'admin', 'security');
INSERT INTO system_config (key_name, key_value, last_updated_by, category) VALUES ('max_retries', '5', 'admin', 'core');