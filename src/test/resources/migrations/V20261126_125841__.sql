DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50) UNIQUE,
    manager_name VARCHAR(255),
    headcount_limit INTEGER DEFAULT 100
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    performance_score INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    client_name VARCHAR(255),
    is_confidential BOOLEAN DEFAULT FALSE,
    project_category VARCHAR(100),
    tags TEXT[]
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    name VARCHAR(255) NOT NULL,
    due_date DATE,
    completed_at TIMESTAMP WITH TIME ZONE,
    notes TEXT,
    is_critical BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER DEFAULT 100
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN audit_log_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_project_id VARCHAR(50);

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 5000000.00, 'New York', 'ENG-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Human Resources', 1000000.00, 'San Francisco', 'HR-002');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 2500000.00, 'Chicago', 'MKT-003');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Finance', 3000000.00, 'New York', 'FIN-004');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Operations', 4000000.00, 'Seattle', 'OPS-005');

INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 120000.00, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 95000.00, 'Junior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 85000.00, 'HR Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 110000.00, 'Marketing Manager');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (4, 'Edward', 'Norton', 'edward@company.com', 105000.00, 'Financial Analyst');

INSERT INTO projects (owner_id, title, budget_allocated, status, priority) VALUES (1, 'Cloud Migration', 500000.00, 'in-progress', 1);
INSERT INTO projects (owner_id, title, budget_allocated, status, priority) VALUES (1, 'Microservices Refactor', 250000.00, 'planning', 2);
INSERT INTO projects (owner_id, title, budget_allocated, status, priority) VALUES (4, 'Q4 Campaign', 150000.00, 'active', 1);
INSERT INTO projects (owner_id, title, budget_allocated, status, priority) VALUES (5, 'Audit Prep', 50000.00, 'on-hold', 3);
INSERT INTO projects (owner_id, title, budget_allocated, status, priority) VALUES (5, 'System Upgrade', 750000.00, 'planned', 1);

INSERT INTO project_milestones (project_id, name, due_date, is_critical) VALUES (1, 'Data Backup', '2024-12-01', TRUE);
INSERT INTO project_milestones (project_id, name, due_date, is_critical) VALUES (1, 'Network Test', '2024-12-15', TRUE);
INSERT INTO project_milestones (project_id, name, due_date, is_critical) VALUES (2, 'Design Phase', '2025-01-10', FALSE);
INSERT INTO project_milestones (project_id, name, due_date, is_critical) VALUES (3, 'Creative Approval', '2024-11-20', TRUE);
INSERT INTO project_milestones (project_id, name, due_date, is_critical) VALUES (5, 'Hardware Procurement', '2025-02-01', TRUE);

INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (1, 1, 'Technical Lead', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (1, 2, 'Developer', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (3, 4, 'Marketing Lead', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (5, 5, 'Finance Lead', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_lead) VALUES (2, 2, 'Support Engineer', FALSE);