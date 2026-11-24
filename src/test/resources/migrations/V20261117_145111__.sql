DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_tasks TO employee_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Human Resources', 'HR', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO projects (title, description, manager_id, status) VALUES ('Database Migration', 'Migrate to PostgreSQL 16', 1, 'active');
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Schema Design', 2);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Data Import', 1);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_id INTEGER;

INSERT INTO departments (name, code, location, budget) VALUES ('Sales', 'SAL', 'Building C', 200000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('David', 'Miller', 'david@company.com', 3, 70000);
INSERT INTO projects (title, description, manager_id, status) VALUES ('Q4 Sales Drive', 'Increase reach', 1, 'planned');
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (2, 'Cold Calling', 3);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (2, 'Market Analysis', 4);

ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN LinkedIn_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN completion_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;

INSERT INTO departments (name, code, location, budget) VALUES ('Marketing', 'MKT', 'Building D', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Davis', 'eve@company.com', 4, 80000);
INSERT INTO projects (title, description, manager_id, status) VALUES ('New Brand Identity', 'Update logo and site', 1, 'active');
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (3, 'Logo Redesign', 5);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (3, 'Website Update', 5);

ALTER TABLE projects ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN review_date DATE;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;

INSERT INTO departments (name, code, location, budget) VALUES ('Operations', 'OPS', 'Building E', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Frank', 'Wilson', 'frank@company.com', 5, 95000);
INSERT INTO projects (title, description, manager_id, status) VALUES ('Supply Chain Upgrade', 'Logistics overhaul', 1, 'planned');
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (4, 'Vendor Audit', 5);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (4, 'Route Optimization', 1);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN approval_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);