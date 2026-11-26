DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE company_meta (
    meta_id INT PRIMARY KEY,
    company_name VARCHAR(255),
    established_year INT,
    tax_identifier VARCHAR(100),
    headquarters_city VARCHAR(100),
    is_public BOOLEAN,
    last_audit_date DATE,
    industry_code INT
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_name VARCHAR(100),
    floor_number INT,
    has_remote_policy BOOLEAN
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    dept_id INT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    hire_date DATE,
    salary INT,
    job_title VARCHAR(50),
    years_experience INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    dept_id INT,
    title VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INT,
    budget_allocated INT,
    status_code VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    description TEXT,
    assigned_to_emp_id INT,
    due_date DATE,
    is_completed BOOLEAN,
    estimated_hours INT,
    actual_hours INT,
    complexity_score INT
);

CREATE TABLE project_members (
    membership_id INT PRIMARY KEY,
    project_id INT,
    emp_id INT,
    role_description VARCHAR(100),
    joined_date DATE,
    is_lead BOOLEAN
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON company_meta TO app_user_read;
GRANT SELECT ON departments TO app_user_read;
GRANT SELECT ON employees TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON company_meta TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_write;

INSERT INTO company_meta (meta_id, company_name, established_year, tax_identifier, headquarters_city, is_public, last_audit_date, industry_code) 
VALUES (1, 'Tech Global Systems', 1998, 'TAX-998273', 'Berlin', TRUE, '2023-12-01', 501);

INSERT INTO departments (dept_id, dept_name, budget, manager_name, floor_number, has_remote_policy) 
VALUES (10, 'Software Engineering', 500000.00, 'Alice Manager', 3, TRUE),
       (20, 'Human Resources', 150000.00, 'Bob Lead', 1, FALSE),
       (30, 'Marketing', 250000.00, 'Charlie Head', 2, TRUE);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title, years_experience) 
VALUES (101, 10, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000, 'Senior Dev', 5),
       (102, 10, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 78000, 'Junior Dev', 2),
       (103, 20, 'Mark', 'Wilson', 'mark.w@example.com', '2019-11-05', 60000, 'HR Spec', 4);

INSERT INTO projects (project_id, dept_id, title, start_date, end_date, priority_level, budget_allocated, status_code) 
VALUES (500, 10, 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 100000, 'ACTIVE'),
       (501, 10, 'Internal Tooling', '2024-02-01', '2024-06-30', 2, 50000, 'PLANNED');

INSERT INTO project_tasks (task_id, project_id, description, assigned_to_emp_id, due_date, is_completed, estimated_hours, actual_hours, complexity_score) 
VALUES (1001, 500, 'Database Schema Redesign', 101, '2024-04-15', FALSE, 40, 0, 8),
       (1002, 500, 'API Integration', 102, '2024-05-20', FALSE, 60, 0, 7),
       (1003, 501, 'Unit Testing Setup', 101, '2024-03-10', TRUE, 20, 22, 3);

INSERT INTO project_members (membership_id, project_id, emp_id, role_description, joined_date, is_lead) 
VALUES (9001, 500, 101, 'Technical Architect', '2024-01-01', TRUE),
       (9002, 500, 102, 'Backend Developer', '2024-01-10', FALSE),
       (9003, 501, 101, 'Lead Consultant', '2024-02-01', TRUE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(30);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;

ALTER TABLE projects ADD COLUMN sponsor_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_rating INT;
ALTER TABLE projects ADD COLUMN total_milestones INT;
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN technical_debt_index INT;
ALTER TABLE projects ADD COLUMN last_status_update TIMESTAMP;

ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_capacity INT;
ALTER TABLE departments ADD COLUMN department_website VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_profit_center BOOLEAN;
ALTER TABLE departments ADD COLUMN report_to_dept_id INT;
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN preferred_meeting_day VARCHAR(10);
ALTER TABLE departments ADD COLUMN regional_code INT;
ALTER TABLE departments ADD COLUMN staff_count_limit INT;
ALTER TABLE departments ADD COLUMN current_location_coordinates VARCHAR(50);