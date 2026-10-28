DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS project_manager;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    log_entry TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    duration_minutes INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255)
);

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT ON projects TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_logs TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE tasks ADD COLUMN modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1000000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2500000.00, 'Building C');

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 70000);

INSERT INTO projects (title, status, priority) VALUES ('Core Migration', 'In Progress', 1);
INSERT INTO projects (title, status, priority) VALUES ('System Audit', 'Pending', 2);
INSERT INTO projects (title, status, priority) VALUES ('UI Refresh', 'Planned', 3);

INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Database Schema Setup', 20);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'API Integration', 40);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'Security Review', 15);

INSERT INTO task_logs (task_id, log_entry, duration_minutes) VALUES (1, 'Initial setup complete', 120);
INSERT INTO task_logs (task_id, log_entry, duration_minutes) VALUES (1, 'Refining indices', 60);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Auditor');

CREATE TABLE archive_employees AS SELECT * FROM employees WHERE 1=0;
CREATE TABLE archive_projects AS SELECT * FROM projects WHERE 1=0;

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN actual_spend NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_employee_id INTEGER;
ALTER TABLE task_logs ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_logs ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

-- End of migration script execution block