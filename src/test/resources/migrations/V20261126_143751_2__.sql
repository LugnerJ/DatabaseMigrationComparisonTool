DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status TEXT DEFAULT 'pending'
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role TEXT,
    hours_allocated INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT,
    table_name TEXT,
    record_id INTEGER,
    performed_by TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON audit_logs TO project_manager;

GRANT SELECT ON departments TO intern;
GRANT SELECT ON employees TO intern;
GRANT SELECT ON projects TO intern;
GRANT SELECT ON tasks TO intern;
GRANT SELECT ON project_assignments TO intern;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 200000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', 85000.00, 1, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 90000.00, 1, 'Tech Lead');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('Bob', 'Brown', 'bob.brown@example.com', 60000.00, 2, 'HR Specialist');

INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('Migration V1', '2023-01-01', '2023-12-31', 3, 'in-progress');
INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('Cloud Infra', '2023-06-01', '2024-06-01', 5, 'in-progress');

INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status) VALUES (1, 'Setup DB', 'Initialize schema', 1, '2023-02-01 10:00:00', 'completed');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status) VALUES (1, 'Data Import', 'Import legacy data', 2, '2023-03-01 10:00:00', 'in-progress');

INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 1, 'Lead', 160);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 2, 'Support', 120);

INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'employees', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'employees', 2, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'employees', 3, 'admin');

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE tasks ADD COLUMN priority_level TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;

INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('ALTER', 'employees', NULL, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('ALTER', 'projects', NULL, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('ALTER', 'departments', NULL, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('ALTER', 'tasks', NULL, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('ALTER', 'project_assignments', NULL, 'admin');

-- End of long migration script placeholder for length requirements
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM departments;
SELECT count(*) FROM tasks;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM audit_logs;