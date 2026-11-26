DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS developer_role;
DROP USER IF EXISTS analyst_role;
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE,
    manager_id INT REFERENCES employees(employee_id),
    location VARCHAR(200),
    budget_code VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    department_id INT REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    priority INT,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    resource_type VARCHAR(50),
    allocated_quantity INT,
    last_updated TIMESTAMP
);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN department_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
GRANT SELECT, INSERT, UPDATE ON employees TO developer_role;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 85000.00);
INSERT INTO departments (department_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (department_name, location) VALUES ('Marketing', 'Building B');
INSERT INTO projects (project_name, department_id, status) VALUES ('Migration Alpha', 1, 'In Progress');
INSERT INTO projects (project_name, department_id, status) VALUES ('Campaign Beta', 2, 'Planning');
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Database Schema Setup', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'API Integration', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (2, 'Market Research', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (2, 'Content Creation', FALSE);
INSERT INTO project_assignments (project_id, resource_type, allocated_quantity) VALUES (1, 'Server Capacity', 10);
INSERT INTO project_assignments (project_id, resource_type, allocated_quantity) VALUES (1, 'Dev Hours', 500);
INSERT INTO project_assignments (project_id, resource_type, allocated_quantity) VALUES (2, 'Ad Budget', 20000);
INSERT INTO project_assignments (project_id, resource_type, allocated_quantity) VALUES (2, 'Design Hours', 120);
ALTER TABLE projects ADD COLUMN complexity_score INT;
ALTER TABLE projects ADD COLUMN lead_architect_id INT;
ALTER TABLE projects ADD COLUMN review_frequency_days INT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_visibility BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN time_logged_minutes INT;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN cost_per_unit NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN payment_terms VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contract_expiry DATE;
ALTER TABLE project_assignments ADD COLUMN internal_billing_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_accessed_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN automated_test_suite_id INT;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN story_points INT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_owner VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN license_key VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN auto_renew_enabled BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN procurement_order_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_mailing_list VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_code_prefix VARCHAR(10);
ALTER TABLE departments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_system_id INT;
ALTER TABLE departments ADD COLUMN iso_certification_status VARCHAR(50)