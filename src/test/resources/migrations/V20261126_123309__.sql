DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS configurations;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE employee_departments (
    link_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    assigned_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor VARCHAR(100),
    details TEXT
);

CREATE TABLE configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (dept_id, name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (dept_id, name, budget) VALUES (2, 'Human Resources', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@example.com', 80000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 75000, 1);
INSERT INTO projects (project_id, title, priority) VALUES (500, 'Cloud Migration', 1);
INSERT INTO project_tasks (project_id, description, assigned_to, status) VALUES (500, 'Setup Database', 101, 'IN_PROGRESS');

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user;
GRANT SELECT ON audit_logs TO app_user;
GRANT SELECT, UPDATE ON configurations TO app_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN location_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN severity INTEGER;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN status SET NOT NULL;
ALTER TABLE configurations ALTER COLUMN config_value SET NOT NULL;
ALTER TABLE employees RENAME COLUMN hire_date TO joined_on;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE audit_logs RENAME COLUMN event_type TO action;
ALTER TABLE configurations RENAME COLUMN is_active TO enabled;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12, 2);
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN description TYPE VARCHAR(1000);
ALTER TABLE audit_logs ALTER COLUMN actor TYPE VARCHAR(200);
ALTER TABLE configurations ALTER COLUMN config_key TYPE VARCHAR(150);
ALTER TABLE employees ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE configurations ADD COLUMN environment VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE configurations ADD COLUMN encryption_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees DROP COLUMN contact_number;
ALTER TABLE departments DROP COLUMN internal_code;
ALTER TABLE projects DROP COLUMN owner_id;
ALTER TABLE project_tasks DROP COLUMN estimated_hours;
ALTER TABLE audit_logs DROP COLUMN ip_address;
ALTER TABLE configurations DROP COLUMN environment;
ALTER TABLE employees ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE configurations ADD COLUMN environment VARCHAR(50);