DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    base_salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score FLOAT,
    department_code VARCHAR(10)
);
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    location_city VARCHAR(100),
    manager_id INTEGER,
    budget_allocation NUMERIC(15, 2)
);
CREATE TABLE company_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    task_description TEXT,
    assigned_employee_id INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN,
    complexity_index INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_ref_id INTEGER,
    employee_ref_id INTEGER,
    role_description VARCHAR(100),
    hours_allocated INTEGER
);
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON company_departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO developer_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO project_manager;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, base_salary, performance_score) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 75000.00, 4.5);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, base_salary, performance_score) VALUES (2, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 82000.00, 4.8);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, base_salary, performance_score) VALUES (3, 'Bob', 'Johnson', 'bob.j@company.com', '2019-11-05', 68000.00, 4.1);
INSERT INTO company_departments (dept_name, location_city, manager_id, budget_allocation) VALUES ('Engineering', 'New York', 1, 500000.00);
INSERT INTO company_departments (dept_name, location_city, manager_id, budget_allocation) VALUES ('Marketing', 'Chicago', 2, 300000.00);
INSERT INTO company_projects (project_name, start_date, end_date, project_status, priority_level) VALUES ('Alpha Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1);
INSERT INTO company_projects (project_name, start_date, end_date, project_status, priority_level) VALUES ('Beta Launch', '2024-02-01', '2024-06-01', 'PLANNED', 2);
INSERT INTO employee_tasks (task_description, assigned_employee_id, deadline, is_completed, complexity_index) VALUES ('Database Refactor', 1, '2023-06-01 12:00:00', FALSE, 5);
INSERT INTO employee_tasks (task_description, assigned_employee_id, deadline, is_completed, complexity_index) VALUES ('UI Component Design', 3, '2023-07-15 17:00:00', FALSE, 3);
INSERT INTO project_assignments (project_ref_id, employee_ref_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 120);
INSERT INTO project_assignments (project_ref_id, employee_ref_id, role_description, hours_allocated) VALUES (1, 3, 'Front-end Developer', 80);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender CHAR(1);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE company_projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE company_projects ADD COLUMN technical_stack VARCHAR(255);
ALTER TABLE company_projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE company_projects ADD COLUMN repository_link VARCHAR(500);
ALTER TABLE company_projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE company_projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE company_projects ADD COLUMN actual_cost NUMERIC(15, 2);
ALTER TABLE company_projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE company_projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE company_projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employee_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN blockers TEXT;
ALTER TABLE employee_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE employee_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE employee_tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN sub_team VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN utilization_rate FLOAT;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_required_1 VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_required_2 VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_required_3 VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;