DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INT REFERENCES departments(id),
    salary INT,
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_employee_id INT REFERENCES employees(id),
    task_name VARCHAR(255),
    estimated_hours INT,
    actual_hours INT,
    priority INT,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 450000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Alice', 'Smith', 'alice.smith@example.com', 1, 95000, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', 1, 80000, 'Junior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Charlie', 'Brown', 'charlie.brown@example.com', 2, 70000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Diana', 'Prince', 'diana.prince@example.com', 3, 65000, 'HR Coordinator');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Edward', 'Norton', 'edward.norton@example.com', 4, 90000, 'Accountant');

INSERT INTO projects (title, description, start_date, department_id, status) VALUES ('Database Migration', 'Migrating systems to PG16', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (title, description, start_date, department_id, status) VALUES ('Q1 Marketing Campaign', 'Promoting new tools', '2023-02-01', 2, 'Pending');
INSERT INTO projects (title, description, start_date, department_id, status) VALUES ('Policy Update', 'Reviewing HR policies', '2023-03-01', 3, 'Completed');
INSERT INTO projects (title, description, start_date, department_id, status) VALUES ('Audit Report', 'Annual fiscal audit', '2023-04-01', 4, 'In Progress');
INSERT INTO projects (title, description, start_date, department_id, status) VALUES ('Internal Optimization', 'Optimizing processes', '2023-05-01', 5, 'Planned');

INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, estimated_hours, actual_hours, priority) VALUES (1, 1, 'Schema Design', 40, 35, 1);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, estimated_hours, actual_hours, priority) VALUES (1, 2, 'Index Creation', 20, 15, 2);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, estimated_hours, actual_hours, priority) VALUES (2, 3, 'Ad Placement', 50, 0, 1);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, estimated_hours, actual_hours, priority) VALUES (3, 4, 'Document Draft', 30, 30, 3);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, estimated_hours, actual_hours, priority) VALUES (4, 5, 'Ledger Balance', 60, 20, 1);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN project_lead INT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_id INT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_score INT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_involved VARCHAR(100),
    details TEXT
);

CREATE TABLE system_settings (
    key VARCHAR(100) PRIMARY KEY,
    value VARCHAR(255),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE work_shifts (
    shift_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    start_time TIMESTAMP,
    end_time TIMESTAMP,
    location_id INT
);

CREATE TABLE locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    address VARCHAR(500),
    capacity INT
);

CREATE TABLE resource_allocations (
    allocation_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    resource_type VARCHAR(50),
    amount NUMERIC(10,2)
);

CREATE TABLE skill_matrix (
    skill_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    skill_name VARCHAR(100),
    proficiency_level INT
);

CREATE TABLE feedback (
    feedback_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    manager_id INT REFERENCES employees(id),
    comments TEXT,
    rating INT
);

INSERT INTO system_settings (key, value) VALUES ('app_version', '1.0.0');
INSERT INTO system_settings (key, value) VALUES ('maintenance_mode', 'false');
INSERT INTO system_settings (key, value) VALUES ('max_connections', '100');
INSERT INTO system_settings (key, value) VALUES ('theme', 'dark');
INSERT INTO system_settings (key, value) VALUES ('timeout_seconds', '30');

INSERT INTO locations (name, address, capacity) VALUES ('HQ', '123 Main St', 500);
INSERT INTO locations (name, address, capacity) VALUES ('Branch 1', '456 Side St', 100);
INSERT INTO locations (name, address, capacity) VALUES ('Remote Office', '789 Web Ave', 0);