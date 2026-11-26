DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_employees;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2) DEFAULT 0.00,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES company_employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(20, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES company_employees(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES company_employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

INSERT INTO company_departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO company_departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO company_departments (name, code) VALUES ('Marketing', 'MKT');

INSERT INTO company_employees (department_id, first_name, last_name, email, hire_date, salary, job_title)
VALUES (1, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 95000.00, 'Senior Developer');
INSERT INTO company_employees (department_id, first_name, last_name, email, hire_date, salary, job_title)
VALUES (1, 'Bob', 'Jones', 'bob.jones@corp.com', '2021-03-22', 85000.00, 'Developer');
INSERT INTO company_employees (department_id, first_name, last_name, email, hire_date, salary, job_title)
VALUES (2, 'Charlie', 'Brown', 'charlie.b@corp.com', '2019-11-01', 70000.00, 'HR Manager');

INSERT INTO projects (owner_id, title, description, budget, start_date, status)
VALUES (1, 'System Migration', 'Migrate database to Postgres 16', 50000.00, '2023-01-01', 'in-progress');

INSERT INTO project_tasks (project_id, title, priority, assigned_to, is_completed)
VALUES (1, 'Setup Schema', 10, 1, FALSE);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, is_completed)
VALUES (1, 'Migrate Users', 5, 2, FALSE);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, is_completed)
VALUES (1, 'Data Validation', 8, 1, FALSE);

ALTER TABLE company_employees ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours NUMERIC(10, 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(20),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);

INSERT INTO audit_log (table_name, operation, user_name) VALUES ('projects', 'CREATE', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('company_employees', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, operation, user_name) VALUES ('company_departments', 'INSERT', 'admin');

-- Add some dummy entries to ensure table size grows
INSERT INTO project_tasks (project_id, title, priority, notes) SELECT 1, 'Task ' || i, 1, 'Details for task ' || i FROM generate_series(1, 50) i;

-- Final cleanup to demonstrate usage of ALTER
ALTER TABLE audit_log ALTER COLUMN operation SET DATA TYPE VARCHAR(50);
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE company_employees ALTER COLUMN email SET NOT NULL;