DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_editor;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    office_location VARCHAR(100),
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    budget NUMERIC(15, 2),
    head_of_department INT REFERENCES employees(employee_id),
    established_date DATE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INT REFERENCES departments(department_id),
    priority_level INT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT,
    joined_at TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    task_details TEXT,
    deadline TIMESTAMP,
    assigned_to INT REFERENCES employees(employee_id),
    estimated_hours INT,
    completion_percentage INT
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    commenter_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    employee_id INT REFERENCES employees(employee_id),
    assignment_date DATE,
    note TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON project_tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;

GRANT SELECT ON employees TO task_editor;
GRANT SELECT ON projects TO task_editor;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO task_editor;
GRANT SELECT, INSERT ON task_comments TO task_editor;
GRANT SELECT, INSERT ON project_assignments TO task_editor;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 'Director');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, job_title, manager_id) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 65000.00, 'Manager', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, job_title, manager_id) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2022-06-10', 55000.00, 'Developer', 2);

INSERT INTO departments (department_id, department_name, budget, head_of_department) VALUES (10, 'Engineering', 500000.00, 1);
INSERT INTO departments (department_id, department_name, budget, head_of_department) VALUES (20, 'Marketing', 250000.00, 2);

INSERT INTO projects (project_id, project_name, status, department_id, priority_level) VALUES (100, 'Cloud Migration', 'Active', 10, 1);
INSERT INTO projects (project_id, project_name, status, department_id, priority_level) VALUES (101, 'Brand Refresh', 'Planning', 20, 2);

INSERT INTO project_tasks (task_id, project_id, task_name, deadline, assigned_to, completion_percentage) VALUES (1000, 100, 'Setup Environment', '2023-12-31 17:00:00', 3, 50);
INSERT INTO project_tasks (task_id, project_id, task_name, deadline, assigned_to, completion_percentage) VALUES (1001, 100, 'Database Schema', '2024-01-15 17:00:00', 3, 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_id INT;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_rank INT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN LinkedIn_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE employees ADD COLUMN dietary_requirements VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN kpi_metric VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN overhead_rate NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_notes TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance VARCHAR(255);
ALTER TABLE employees ADD COLUMN previous_experience_years INT;
ALTER TABLE projects ADD COLUMN resource_allocation_percentage INT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE projects ADD COLUMN slack_channel_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN Jira_project_key VARCHAR(10);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN uptime_requirement_percent NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN support_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN data_privacy_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN incident_priority_default INT;
ALTER TABLE employees ADD COLUMN work_cell_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(20);