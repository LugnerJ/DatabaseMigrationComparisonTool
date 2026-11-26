DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    head_employee_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE department_budgets (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    fiscal_year INT NOT NULL,
    allocated_amount NUMERIC(15, 2) NOT NULL,
    spent_amount NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    deadline DATE NOT NULL,
    description TEXT,
    priority INT DEFAULT 1,
    progress_percentage INT DEFAULT 0
);
CREATE TABLE employee_tasks (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    task_body TEXT,
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    milestone_id INT REFERENCES project_milestones(id),
    role_description VARCHAR(255),
    hours_allocated INT DEFAULT 0
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON department_budgets TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON department_budgets TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON employee_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000.00, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, '2019-03-22', 95000.00, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Johnson', 'bjohnson@corp.com', 2, '2021-06-10', 60000.00, 'HR Coordinator');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Brown', 'abrown@corp.com', 3, '2018-11-05', 75000.00, 'Financial Analyst');
INSERT INTO project_milestones (project_name, deadline, description, priority) VALUES ('Cloud Migration', '2025-12-31', 'Migrate all servers to AWS', 1);
INSERT INTO project_milestones (project_name, deadline, description, priority) VALUES ('Employee Portal', '2024-06-30', 'Revamp HR dashboard', 2);
INSERT INTO employee_tasks (employee_id, title, task_body, due_date) VALUES (1, 'Refactor Auth Module', 'Rewrite login logic', '2024-02-01');
INSERT INTO employee_tasks (employee_id, title, task_body, due_date) VALUES (2, 'Kubernetes Setup', 'Define deployment manifests', '2024-02-15');
INSERT INTO employee_tasks (employee_id, title, task_body, due_date) VALUES (3, 'Policy Update', 'Review handbook', '2024-03-01');
INSERT INTO project_assignments (employee_id, milestone_id, role_description, hours_allocated) VALUES (1, 1, 'Primary Coder', 120);
INSERT INTO project_assignments (employee_id, milestone_id, role_description, hours_allocated) VALUES (2, 1, 'Architect', 80);
INSERT INTO project_assignments (employee_id, milestone_id, role_description, hours_allocated) VALUES (3, 2, 'Project Manager', 40);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN capacity INT;
ALTER TABLE project_milestones ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN client_contact VARCHAR(255);
ALTER TABLE employee_tasks ADD COLUMN priority_level INT;
ALTER TABLE employee_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE employee_tasks ADD COLUMN actual_hours INT;
ALTER TABLE department_budgets ADD COLUMN region VARCHAR(50);
ALTER TABLE department_budgets ADD COLUMN currency VARCHAR(3);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_milestones ADD COLUMN status VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN methodology VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN difficulty_score INT;
ALTER TABLE department_budgets ADD COLUMN approval_date DATE;
ALTER TABLE department_budgets ADD COLUMN fiscal_quarter INT;
ALTER TABLE project_assignments ADD COLUMN access_level INT;
ALTER TABLE project_assignments ADD COLUMN security_clearance VARCHAR(50)