DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE,
    location VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    details TEXT,
    hours_estimated INTEGER,
    hours_spent INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN sprint_count INTEGER;
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;

INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-01', 80000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-02-15', 75000.00);
INSERT INTO departments (department_name, location, manager_id) VALUES ('Engineering', 'New York', 1);
INSERT INTO projects (project_name, budget, department_id, status) VALUES ('Cloud Migration', 500000.00, 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, due_date) VALUES (1, 'Setup AWS environment', 2, 1, '2024-12-31');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, due_date) VALUES (1, 'Database Schema Design', 1, 1, '2024-11-30');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, due_date) VALUES (1, 'Security Audit', 2, 2, '2025-01-15');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, due_date) VALUES (1, 'Load Testing', 1, 3, '2025-02-01');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, due_date) VALUES (1, 'CI/CD Pipeline', 2, 2, '2024-12-15');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, due_date) VALUES (1, 'Team Training', 1, 4, '2025-03-01');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, due_date) VALUES (1, 'API Documentation', 2, 3, '2025-03-15');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, due_date) VALUES (1, 'User Acceptance Test', 1, 1, '2025-04-01');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, due_date) VALUES (1, 'Final Deployment', 2, 1, '2025-04-15');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, due_date) VALUES (1, 'Post-Launch Review', 1, 2, '2025-05-01');