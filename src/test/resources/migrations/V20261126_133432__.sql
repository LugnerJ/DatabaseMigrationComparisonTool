DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    base_salary NUMERIC(12, 2),
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    deadline DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE time_entries (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    hours_worked NUMERIC(5, 2),
    entry_date DATE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100)
);

CREATE TABLE company_meta (
    key_id VARCHAR(50) PRIMARY KEY,
    val_data TEXT,
    last_updated TIMESTAMP
);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, time_entries, project_assignments, company_meta TO app_user;
GRANT SELECT ON departments, employees, projects, time_entries, project_assignments TO report_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);

INSERT INTO employees (first_name, last_name, email, department_id, base_salary, hire_date) VALUES ('John', 'Doe', 'john@example.com', 1, 95000.00, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, base_salary, hire_date) VALUES ('Jane', 'Smith', 'jane@example.com', 1, 105000.00, '2019-05-20');
INSERT INTO employees (first_name, last_name, email, department_id, base_salary, hire_date) VALUES ('Alice', 'Brown', 'alice@example.com', 2, 80000.00, '2021-03-10');
INSERT INTO employees (first_name, last_name, email, department_id, base_salary, hire_date) VALUES ('Bob', 'White', 'bob@example.com', 3, 75000.00, '2022-06-01');
INSERT INTO employees (first_name, last_name, email, department_id, base_salary, hire_date) VALUES ('Charlie', 'Green', 'charlie@example.com', 4, 70000.00, '2022-07-15');

INSERT INTO projects (title, deadline, department_id) VALUES ('Alpha System', '2024-12-31', 1);
INSERT INTO projects (title, deadline, department_id) VALUES ('Beta Migration', '2024-06-30', 1);
INSERT INTO projects (title, deadline, department_id) VALUES ('Internal Portal', '2025-01-01', 1);
INSERT INTO projects (title, deadline, department_id) VALUES ('Staff Audit', '2024-08-30', 2);
INSERT INTO projects (title, deadline, department_id) VALUES ('Revenue Growth', '2024-12-01', 3);

INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'Senior Developer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 2, 'Project Manager');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (3, 4, 'Consultant');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (4, 5, 'Analyst');

INSERT INTO time_entries (employee_id, project_id, hours_worked, entry_date) VALUES (1, 1, 8.0, '2024-01-02');
INSERT INTO time_entries (employee_id, project_id, hours_worked, entry_date) VALUES (2, 1, 7.5, '2024-01-02');
INSERT INTO time_entries (employee_id, project_id, hours_worked, entry_date) VALUES (1, 2, 4.0, '2024-01-03');
INSERT INTO time_entries (employee_id, project_id, hours_worked, entry_date) VALUES (2, 2, 8.0, '2024-01-03');
INSERT INTO time_entries (employee_id, project_id, hours_worked, entry_date) VALUES (3, 4, 6.0, '2024-01-03');
INSERT INTO time_entries (employee_id, project_id, hours_worked, entry_date) VALUES (4, 5, 5.5, '2024-01-04');
INSERT INTO time_entries (employee_id, project_id, hours_worked, entry_date) VALUES (5, 5, 8.0, '2024-01-04');
INSERT INTO time_entries (employee_id, project_id, hours_worked, entry_date) VALUES (1, 1, 8.0, '2024-01-05');
INSERT INTO time_entries (employee_id, project_id, hours_worked, entry_date) VALUES (2, 1, 8.0, '2024-01-05');
INSERT INTO time_entries (employee_id, project_id, hours_worked, entry_date) VALUES (3, 4, 8.0, '2024-01-05');

INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('tax_year', '2024', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('region', 'NorthAmerica', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('version', '1.0.4', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('mode', 'production', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE projects ADD COLUMN priority INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE time_entries ADD COLUMN notes TEXT;
ALTER TABLE company_meta ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE employees SET middle_name = 'Middle' WHERE id = 1;
UPDATE departments SET office_location = 'Building A' WHERE id = 1;
UPDATE projects SET description = 'Main alpha project' WHERE id = 1;
UPDATE time_entries SET notes = 'Standard development work' WHERE id = 1;

INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('maint_mode', 'false', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('backup_enabled', 'true', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('log_level', 'info', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('max_connections', '100', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('timeout', '30s', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('retry_limit', '3', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('thread_count', '4', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('cache_size', '1024', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('encryption', 'AES256', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('api_key', 'hidden', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('db_host', 'localhost', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('db_port', '5432', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('protocol', 'https', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('client_id', 'prod_client_001', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('environment', 'live', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('tz', 'UTC', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('encoding', 'UTF-8', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('locale', 'en_US', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('primary_admin', 'root', CURRENT_TIMESTAMP);
INSERT INTO company_meta (key_id, val_data, last_updated) VALUES ('secondary_admin', 'sysadmin', CURRENT_TIMESTAMP);