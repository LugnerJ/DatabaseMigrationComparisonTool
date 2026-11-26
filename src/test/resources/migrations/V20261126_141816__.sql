DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE department_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    assignment_start TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    assignment_end TIMESTAMP WITH TIME ZONE,
    role_description TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_assignments TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO developer_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON department_assignments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Berlin');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('Legal', 200000.00, 'Paris');

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000, 'Team Lead');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 85000, 'Content Manager');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'White', 'bob.white@corp.com', 3, 75000, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Black', 'charlie.black@corp.com', 4, 80000, 'Account Executive');

INSERT INTO projects (project_name, start_date, end_date, budget_allocated, status, manager_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 100000, 'In Progress', 2);
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, status, manager_id) VALUES ('Market Expansion', '2023-06-01', '2024-06-01', 50000, 'Planning', 3);
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, status, manager_id) VALUES ('Employee Portal', '2023-09-01', '2023-11-01', 25000, 'Active', 1);

INSERT INTO project_tasks (project_id, title, description, priority, due_date, assigned_to) VALUES (1, 'Setup VPC', 'Configure network infrastructure', 1, '2023-02-01', 1);
INSERT INTO project_tasks (project_id, title, description, priority, due_date, assigned_to) VALUES (1, 'Migrate DB', 'Move records to cloud', 2, '2023-03-01', 2);
INSERT INTO project_tasks (project_id, title, description, priority, due_date, assigned_to) VALUES (2, 'Campaign Strategy', 'Define marketing channels', 1, '2023-07-01', 3);
INSERT INTO project_tasks (project_id, title, description, priority, due_date, assigned_to) VALUES (3, 'UI Design', 'Create layout for portal', 3, '2023-10-01', 1);
INSERT INTO project_tasks (project_id, title, description, priority, due_date, assigned_to) VALUES (3, 'API Integration', 'Connect backend to UI', 1, '2023-10-15', 2);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE department_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE department_assignments ADD COLUMN reports_to INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;