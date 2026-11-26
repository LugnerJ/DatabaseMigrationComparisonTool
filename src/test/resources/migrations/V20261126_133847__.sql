DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS service_app;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    address_line1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_metadata (
    meta_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    category VARCHAR(50),
    tags TEXT,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN project_value NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;

INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 72000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (4, 'Diana', 'Prince', 'diana@company.com', 110000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (5, 'Edward', 'Norton', 'ed@company.com', 68000.00);

INSERT INTO departments (department_id, department_name, budget) VALUES (10, 'Engineering', 500000.00);
INSERT INTO departments (department_id, department_name, budget) VALUES (20, 'Marketing', 250000.00);
INSERT INTO departments (department_id, department_name, budget) VALUES (30, 'Sales', 300000.00);

INSERT INTO projects (project_id, project_name, status) VALUES (101, 'Migration Alpha', 'In Progress');
INSERT INTO projects (project_id, project_name, status) VALUES (102, 'Data Pipeline', 'Planned');
INSERT INTO projects (project_id, project_name, status) VALUES (103, 'UI Refresh', 'Completed');

INSERT INTO project_metadata (meta_id, project_id, category, priority_level) VALUES (1, 101, 'Infrastructure', 1);
INSERT INTO project_metadata (meta_id, project_id, category, priority_level) VALUES (2, 102, 'Analytics', 2);
INSERT INTO project_metadata (meta_id, project_id, category, priority_level) VALUES (3, 103, 'Frontend', 3);

INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (5001, 101, 'Database Schema update', 'High');
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (5002, 101, 'Backup verification', 'Medium');
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (5003, 102, 'API Endpoint design', 'High');
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (5004, 103, 'CSS Framework migration', 'Low');

GRANT SELECT ON employees TO service_app;
GRANT SELECT ON departments TO service_app;
GRANT SELECT ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
REVOKE ALL PRIVILEGES ON TABLE employee_details FROM service_app;