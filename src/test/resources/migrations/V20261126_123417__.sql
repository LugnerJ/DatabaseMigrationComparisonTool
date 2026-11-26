DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    description TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    birth_date DATE,
    address VARCHAR(500),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    project_lead_id INTEGER REFERENCES employees(employee_id),
    notes TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    is_primary_lead BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN employee_rank INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;

INSERT INTO departments (name, location, budget, description) VALUES ('Engineering', 'Building A', 500000.00, 'Software development and hardware engineering');
INSERT INTO departments (name, location, budget, description) VALUES ('Human Resources', 'Building B', 100000.00, 'Employee relations and recruitment');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'John', 'Doe', 'jdoe@company.com', 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Jane', 'Smith', 'jsmith@company.com', 'Engineering Manager');
INSERT INTO projects (department_id, project_name, status, priority, budget_allocated) VALUES (1, 'Cloud Migration', 'In Progress', 1, 250000.00);
INSERT INTO tasks (project_id, task_name, description, status, estimated_hours) VALUES (1, 'Database Schema Design', 'Drafting the new PostgreSQL schema', 'Pending', 40);
INSERT INTO tasks (project_id, task_name, description, status, estimated_hours) VALUES (1, 'API Endpoint Setup', 'Creating RESTful endpoints', 'Pending', 80);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Project Manager');

-- Additional data population for complexity
INSERT INTO departments (name, location, budget, description) VALUES ('Marketing', 'Building C', 200000.00, 'Content and advertising');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (3, 'Alice', 'Johnson', 'ajohnson@company.com', 'Marketing Specialist');
INSERT INTO projects (department_id, project_name, status, priority, budget_allocated) VALUES (3, 'Social Media Campaign', 'Planning', 2, 50000.00);
INSERT INTO tasks (project_id, task_name, description, status, estimated_hours) VALUES (2, 'Social Content Plan', 'Create monthly calendar', 'In Progress', 20);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Content Strategist');

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN is_primary_lead SET DEFAULT FALSE;

-- Ensure constraints (Placeholder style for complex expressions)
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10) DEFAULT 'US-EAST';
ALTER TABLE employees ADD COLUMN portal_access_id UUID DEFAULT gen_random_uuid();
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN legacy_system_id VARCHAR(50) DEFAULT 'N/A';

-- Final validation dummy operations
UPDATE departments SET internal_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE employees SET employee_rank = 1 WHERE email = 'jdoe@company.com';
UPDATE projects SET version_number = 2 WHERE project_name = 'Cloud Migration';
UPDATE tasks SET complexity_level = 'High' WHERE task_name = 'Database Schema Design';
UPDATE project_assignments SET performance_rating = 5 WHERE role = 'Lead Developer';