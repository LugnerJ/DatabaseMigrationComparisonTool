DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_branches;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS data_analyst;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(255) NOT NULL,
    region_code VARCHAR(10),
    office_address TEXT,
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    sq_footage INT
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    branch_id INT REFERENCES company_branches(branch_id),
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(50) UNIQUE,
    cost_center_id INT,
    head_of_dept VARCHAR(255),
    floor_number INT,
    email_contact VARCHAR(255)
);

CREATE TABLE employee_details (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    phone_number VARCHAR(20),
    hire_date DATE,
    job_title VARCHAR(100),
    salary NUMERIC(15, 2),
    emergency_contact VARCHAR(255),
    is_remote BOOLEAN,
    skills TEXT[],
    years_of_experience INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level VARCHAR(20),
    client_name VARCHAR(255),
    contract_value NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to_emp_id INT REFERENCES employee_details(emp_id),
    due_date DATE,
    completion_percentage INT,
    notes TEXT,
    priority_score INT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employee_details(emp_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP,
    hourly_rate NUMERIC(10, 2),
    is_lead BOOLEAN
);

INSERT INTO company_branches (branch_id, branch_name, region_code, office_address, established_date, budget_allocation) 
VALUES (1, 'North HQ', 'N01', '123 Tech Lane', '2020-01-01', 5000000.00);

INSERT INTO departments (dept_id, branch_id, dept_name, dept_code) 
VALUES (1, 1, 'Engineering', 'ENG-001');

INSERT INTO employee_details (emp_id, dept_id, first_name, last_name, salary) 
VALUES (1, 1, 'John', 'Doe', 95000.00);

INSERT INTO projects (project_id, project_name, contract_value) 
VALUES (1, 'Cloud Migration', 250000.00);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to_emp_id) 
VALUES (1, 1, 'Database Schema Design', 1);

GRANT SELECT ON company_branches TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employee_details TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON company_branches TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app;

ALTER TABLE company_branches ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE company_branches ADD COLUMN site_manager_id INT;
ALTER TABLE departments ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_capacity INT;
ALTER TABLE employee_details ADD COLUMN date_of_birth DATE;
ALTER TABLE employee_details ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_partner_id INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN bonus_potential NUMERIC(10, 2);

CREATE INDEX idx_emp_dept ON employee_details(dept_id);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_branch_region ON company_branches(region_code);
CREATE INDEX idx_dept_code ON departments(dept_code);
CREATE INDEX idx_proj_priority ON projects(priority_level);

SELECT setval(pg_get_serial_sequence('company_branches', 'branch_id'), 100);
SELECT setval(pg_get_serial_sequence('departments', 'dept_id'), 100);
SELECT setval(pg_get_serial_sequence('employee_details', 'emp_id'), 100);
SELECT setval(pg_get_serial_sequence('projects', 'project_id'), 100);
SELECT setval(pg_get_serial_sequence('project_tasks', 'task_id'), 100);
SELECT setval(pg_get_serial_sequence('project_assignments', 'assignment_id'), 100);