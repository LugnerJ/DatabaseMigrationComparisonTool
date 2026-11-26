DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status VARCHAR(20) DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_primary BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    changed_by VARCHAR(50),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (name, budget, location, description) VALUES ('Engineering', 500000.00, 'Building A', 'Software and Hardware development team');
INSERT INTO departments (name, budget, location, description) VALUES ('Marketing', 200000.00, 'Building B', 'Public relations and brand management');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 70000.00, 'Junior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-07-10', 65000.00, 'Marketing Specialist');

INSERT INTO projects (name, status, priority, start_date, budget_allocated, department_id, manager_id) VALUES ('System Migration', 'in-progress', 5, '2023-10-01', 50000.00, 1, 1);
INSERT INTO projects (name, status, priority, start_date, budget_allocated, department_id, manager_id) VALUES ('Campaign Alpha', 'planned', 3, '2024-01-01', 20000.00, 2, 3);

INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours, priority_level) VALUES (1, 'Database Schema', 'Design the new database schema', 1, '2023-11-01 17:00:00', 'in-progress', 40, 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours, priority_level) VALUES (1, 'Data Migration', 'Execute data transfer scripts', 2, '2023-11-15 17:00:00', 'pending', 80, 4);

INSERT INTO project_assignments (project_id, employee_id, role, is_primary) VALUES (1, 1, 'Project Manager', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role, is_primary) VALUES (1, 2, 'Developer', FALSE);

INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, previous_value, new_value) VALUES ('INSERT', 'employees', 1, 'system_admin', NULL, '{"first_name": "Alice"}');
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, previous_value, new_value) VALUES ('INSERT', 'projects', 1, 'system_admin', NULL, '{"name": "System Migration"}');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN country_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;