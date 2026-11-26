DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    office_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    address_line VARCHAR(200),
    city VARCHAR(50),
    postal_code VARCHAR(20),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    client_name VARCHAR(100),
    description TEXT,
    project_phase VARCHAR(30)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(150) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    severity_level VARCHAR(20),
    created_by VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_in_project VARCHAR(50),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_role;
GRANT manager_role TO app_user;

INSERT INTO departments (dept_name, location, budget, office_code) VALUES ('Engineering', 'New York', 500000.00, 'NYC-01');
INSERT INTO departments (dept_name, location, budget, office_code) VALUES ('Marketing', 'Chicago', 250000.00, 'CHI-02');
INSERT INTO departments (dept_name, location, budget, office_code) VALUES ('Sales', 'Los Angeles', 300000.00, 'LAX-03');
INSERT INTO departments (dept_name, location, budget, office_code) VALUES ('Human Resources', 'Austin', 150000.00, 'AUS-04');
INSERT INTO departments (dept_name, location, budget, office_code) VALUES ('Operations', 'Seattle', 400000.00, 'SEA-05');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00, 1, 'Tech Lead');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2019-11-05', 75000.00, 2, 'Marketing Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Bob', 'Davis', 'bob.davis@corp.com', '2022-07-10', 60000.00, 3, 'Sales Associate');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Charlie', 'Wilson', 'charlie.wilson@corp.com', '2023-02-14', 65000.00, 5, 'Ops Coordinator');

INSERT INTO projects (project_name, start_date, budget_allocated, dept_id, project_phase) VALUES ('Cloud Migration', '2024-01-01', 100000.00, 1, 'Planning');
INSERT INTO projects (project_name, start_date, budget_allocated, dept_id, project_phase) VALUES ('Brand Refresh', '2024-02-01', 50000.00, 2, 'Execution');
INSERT INTO projects (project_name, start_date, budget_allocated, dept_id, project_phase) VALUES ('Q1 Sales Drive', '2024-01-15', 20000.00, 3, 'Reporting');
INSERT INTO projects (project_name, start_date, budget_allocated, dept_id, project_phase) VALUES ('Hiring Spree', '2024-03-01', 10000.00, 4, 'Research');
INSERT INTO projects (project_name, start_date, budget_allocated, dept_id, project_phase) VALUES ('Legacy System Cleanup', '2024-04-01', 75000.00, 1, 'Initiation');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, severity_level) VALUES (1, 'Data Backup', 1, '2024-02-01', 20, 'High');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, severity_level) VALUES (1, 'Server Provisioning', 2, '2024-02-15', 40, 'Critical');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, severity_level) VALUES (2, 'Logo Design', 3, '2024-03-01', 30, 'Medium');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, severity_level) VALUES (3, 'Lead Contact', 4, '2024-02-28', 15, 'Low');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, severity_level) VALUES (5, 'Code Cleanup', 1, '2024-05-01', 100, 'Medium');

INSERT INTO project_assignments (project_id, emp_id, role_in_project, allocation_percentage, start_date) VALUES (1, 1, 'Lead', 50, '2024-01-01');
INSERT INTO project_assignments (project_id, emp_id, role_in_project, allocation_percentage, start_date) VALUES (1, 2, 'Architect', 100, '2024-01-01');
INSERT INTO project_assignments (project_id, emp_id, role_in_project, allocation_percentage, start_date) VALUES (2, 3, 'Manager', 80, '2024-02-01');
INSERT INTO project_assignments (project_id, emp_id, role_in_project, allocation_percentage, start_date) VALUES (3, 4, 'Salesman', 100, '2024-01-15');
INSERT INTO project_assignments (project_id, emp_id, role_in_project, allocation_percentage, start_date) VALUES (5, 1, 'Maintainer', 20, '2024-04-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN internal_mail_index INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;