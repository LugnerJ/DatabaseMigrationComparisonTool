DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    cost_center_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    office_floor INTEGER,
    building_id VARCHAR(50)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary_level INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(255),
    is_remote BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER,
    performance_rating NUMERIC(3, 2),
    skills_list TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    client_name VARCHAR(255),
    manager_id INTEGER REFERENCES employees(employee_id),
    is_confidential BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20),
    documentation_url VARCHAR(500)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    summary TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    effort_hours INTEGER,
    severity VARCHAR(50),
    task_type VARCHAR(50),
    reviewer_id INTEGER REFERENCES employees(employee_id),
    git_branch_name VARCHAR(255),
    milestone_id INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    supervisor_id INTEGER REFERENCES employees(employee_id),
    compliance_check_status VARCHAR(50),
    internal_notes TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_audit_reference VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_allocation_percentage NUMERIC(5, 2);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building A', 450000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building D', 800000.00);

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('David', 'Wilson', 'david@company.com', 3);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Eve', 'Davis', 'eve@company.com', 4);

INSERT INTO projects (title, status, budget_allocated) VALUES ('Cloud Migration', 'In Progress', 100000.00);
INSERT INTO projects (title, status, budget_allocated) VALUES ('App Redesign', 'Planning', 50000.00);
INSERT INTO projects (title, status, budget_allocated) VALUES ('Database Upgrade', 'Completed', 75000.00);
INSERT INTO projects (title, status, budget_allocated) VALUES ('Security Audit', 'Active', 20000.00);
INSERT INTO projects (title, status, budget_allocated) VALUES ('Legacy Sunset', 'Hold', 10000.00);

INSERT INTO tasks (project_id, assigned_to, summary) VALUES (1, 1, 'Setup environment');
INSERT INTO tasks (project_id, assigned_to, summary) VALUES (1, 2, 'Migrate schemas');
INSERT INTO tasks (project_id, assigned_to, summary) VALUES (2, 3, 'Create mockups');
INSERT INTO tasks (project_id, assigned_to, summary) VALUES (3, 4, 'Run benchmarks');
INSERT INTO tasks (project_id, assigned_to, summary) VALUES (4, 5, 'Review logs');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'UX Researcher');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 4, 'Sales Liaison');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 5, 'Ops Lead');