DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location_code INT,
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    department_id INT REFERENCES departments(id)
);

CREATE TABLE employee_departments (
    employee_id INT REFERENCES employees(id),
    department_id INT REFERENCES departments(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    is_primary BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (employee_id, department_id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    total_hours INT DEFAULT 0,
    client_name VARCHAR(255),
    is_billable BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_employee_id INT REFERENCES employees(id),
    due_date DATE,
    priority INT,
    description TEXT,
    estimated_hours INT,
    actual_hours INT,
    completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO developer_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT developer_role TO app_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building_number INT;
ALTER TABLE employees ADD COLUMN parking_spot_id INT;
ALTER TABLE employees ADD COLUMN building_access_level INT;
ALTER TABLE employees ADD COLUMN years_of_service INT;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN password_hash VARCHAR(500);

ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN internal_budget_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN technical_stack_description TEXT;
ALTER TABLE projects ADD COLUMN security_classification_level INT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(2048);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(2048);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN priority_score FLOAT;
ALTER TABLE projects ADD COLUMN estimated_revenue NUMERIC(15, 2);

ALTER TABLE project_tasks ADD COLUMN sub_task_id INT;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INT;
ALTER TABLE project_tasks ADD COLUMN verification_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN QA_engineer_id INT;
ALTER TABLE project_tasks ADD COLUMN last_modified_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN time_spent_in_minutes INT;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_level VARCHAR(20);

ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN site_location_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_floor_number INT;
ALTER TABLE departments ADD COLUMN is_cost_center BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_system_id INT;
ALTER TABLE departments ADD COLUMN secondary_system_id INT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN timezone_offset INTERVAL;

ALTER TABLE employee_departments ADD COLUMN role_description TEXT;
ALTER TABLE employee_departments ADD COLUMN active_participation BOOLEAN;
ALTER TABLE employee_departments ADD COLUMN manager_approval_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE employee_departments ADD COLUMN internal_access_token VARCHAR(255);
ALTER TABLE employee_departments ADD COLUMN training_completion_date DATE;
ALTER TABLE employee_departments ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE employee_departments ADD COLUMN security_clearance_date DATE;
ALTER TABLE employee_departments ADD COLUMN performance_rating INT;
ALTER TABLE employee_departments ADD COLUMN peer_review_score INT;
ALTER TABLE employee_departments ADD COLUMN comments_text TEXT;

INSERT INTO departments (department_name, budget) VALUES ('Engineering', 5000000.00);
INSERT INTO departments (department_name, budget) VALUES ('Human Resources', 1200000.00);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2);
INSERT INTO projects (project_name, status, client_name) VALUES ('Database Migration', 'In Progress', 'Global Corp');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Schema Design', 'Define table structures');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Data Loading', 'Migrate CSV records');
INSERT INTO projects (project_name, status, client_name) VALUES ('Cloud Infrastructure', 'Planned', 'Sky Systems');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (2, 'Node Setup', 'Provision instances');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (2, 'Security Hardening', 'Apply firewall rules');
INSERT INTO departments (department_name, budget) VALUES ('Finance', 3000000.00);
INSERT INTO departments (department_name, budget) VALUES ('Legal', 2000000.00);
INSERT INTO departments (department_name, budget) VALUES ('Marketing', 1500000.00);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 3);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'White', 'bob.white@example.com', 4);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Green', 'charlie.green@example.com', 5);
INSERT INTO projects (project_name, status, client_name) VALUES ('Alpha Strategy', 'Complete', 'Internal');
INSERT INTO projects (project_name, status, client_name) VALUES ('Beta Testing', 'Active', 'Beta Labs');
INSERT INTO projects (project_name, status, client_name) VALUES ('Gamma Research', 'Initiated', 'Academic Partners');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Analysis', 'Market trend analysis');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (4, 'Unit Testing', 'Run test suites');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (5, 'Literature Review', 'Summarize research');