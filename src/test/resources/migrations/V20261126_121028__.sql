DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_user;

CREATE ROLE manager_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT,
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10),
    floor_number INT
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INT REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(255),
    ssn_hash VARCHAR(64)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    dept_id INT REFERENCES departments(dept_id),
    status VARCHAR(50),
    priority_level INT,
    team_lead_id INT REFERENCES employees(emp_id),
    description TEXT,
    milestone_count INT DEFAULT 0
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    complexity_score INT,
    task_type VARCHAR(50),
    priority_rank INT,
    reviewer_id INT REFERENCES employees(emp_id)
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_last4 VARCHAR(4);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN country_of_birth VARCHAR(100);
ALTER TABLE employees ADD COLUMN current_address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN current_address_line2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN current_city VARCHAR(100);
ALTER TABLE employees ADD COLUMN current_state VARCHAR(100);
ALTER TABLE employees ADD COLUMN current_zip_code VARCHAR(20);

ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_comments TEXT;
ALTER TABLE projects ADD COLUMN internal_audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN compliance_officer_id INT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN tech_stack_primary VARCHAR(100);
ALTER TABLE projects ADD COLUMN tech_stack_secondary VARCHAR(100);
ALTER TABLE projects ADD COLUMN git_repository_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN sub_task_of INT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN hourly_rate_override NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN attachments_count INT;
ALTER TABLE project_tasks ADD COLUMN last_modified_by INT;
ALTER TABLE project_tasks ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, UPDATE(is_completed, actual_hours) ON project_tasks TO staff_user;

GRANT manager_role TO staff_user;

INSERT INTO departments (dept_id, dept_name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (2, 'Human Resources', 100000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1);

INSERT INTO projects (project_id, project_name, dept_id, status) VALUES (1001, 'Migration Alpha', 1, 'In Progress');

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to) VALUES (5001, 1001, 'Set up database schema', 101);