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
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    completed_at TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON employees, projects, project_tasks, project_members, departments TO data_analyst;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Chicago', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Austin', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('IT', 'Seattle', 400000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00, 'D01');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Bob', 'Jones', 'bob@company.com', 75000.00, 'D02');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Charlie', 'Brown', 'charlie@company.com', 95000.00, 'D01');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('David', 'Wilson', 'david@company.com', 65000.00, 'D03');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Eve', 'Davis', 'eve@company.com', 72000.00, 'D04');

INSERT INTO projects (project_name, status, manager_id) VALUES ('Migration A', 'active', 1);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Integration B', 'planned', 3);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Refactoring C', 'active', 1);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Security Audit', 'pending', 2);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Frontend Update', 'active', 4);

INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Schema Design', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Migration', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'API Setup', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Testing', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Review Code', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Deployment', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Patching', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Reporting', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (5, 'UI Mockups', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (5, 'Implementation', 2);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN current_address TEXT;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center INTEGER;
ALTER TABLE departments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN start_date DATE;
ALTER TABLE project_members ADD COLUMN end_date DATE;
ALTER TABLE project_members ADD COLUMN participation_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN feedback TEXT;