DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    manager_id INT,
    location_code VARCHAR(50)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    dept_id INT REFERENCES departments(dept_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_assigned VARCHAR(50),
    join_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES employees(employee_id),
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, TRUE, 'D01', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (2, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 72000.00, TRUE, 'D01', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (3, 'Charlie', 'Davis', 'charlie@company.com', '2019-11-05', 95000.00, TRUE, 'D02', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (4, 'Diana', 'Prince', 'diana@company.com', '2022-07-19', 68000.00, TRUE, 'D02', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (5, 'Edward', 'Norton', 'edward@company.com', '2023-01-10', 55000.00, TRUE, 'D03', CURRENT_TIMESTAMP);

INSERT INTO departments VALUES (1, 'Engineering', 1, 'NYC-01');
INSERT INTO departments VALUES (2, 'Marketing', 3, 'LAX-02');
INSERT INTO departments VALUES (3, 'Human Resources', 5, 'CHI-03');

INSERT INTO projects VALUES (101, 'Cloud Migration', '2024-01-01', '2024-12-31', 500000.00, 1, 'In Progress');
INSERT INTO projects VALUES (102, 'Brand Overhaul', '2024-02-01', '2024-08-01', 150000.00, 2, 'Planning');

INSERT INTO project_members VALUES (1, 101, 1, 'Lead Engineer', '2024-01-01');
INSERT INTO project_members VALUES (2, 101, 2, 'Developer', '2024-01-05');
INSERT INTO project_members VALUES (3, 102, 3, 'Creative Lead', '2024-02-01');
INSERT INTO project_members VALUES (4, 102, 4, 'Social Media Manager', '2024-02-05');

INSERT INTO project_tasks VALUES (1001, 101, 'Setup Database Cluster', 1, '2024-03-01 17:00:00', 1, FALSE);
INSERT INTO project_tasks VALUES (1002, 101, 'Refactor API Endpoints', 2, '2024-04-01 17:00:00', 2, FALSE);
INSERT INTO project_tasks VALUES (1003, 102, 'Design New Logo', 1, '2024-03-15 17:00:00', 3, FALSE);
INSERT INTO project_tasks VALUES (1004, 102, 'Prepare Campaign Slides', 3, '2024-05-20 17:00:00', 4, FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INT;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN social_security_last_four VARCHAR(4);
ALTER TABLE employees ADD COLUMN current_project_id INT;
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_state VARCHAR(5);
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN billing_rate_hourly NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN requires_vpn BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_window_start TIME;
ALTER TABLE projects ADD COLUMN maintenance_window_end TIME;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(6, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(6, 2);
ALTER TABLE project_tasks ADD COLUMN blocked_by_task_id INT;
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN difficulty_points INT;
ALTER TABLE project_tasks ADD COLUMN resolution_reason VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN impact_analysis TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reference_document_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN color_code_hex VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN external_ticket_reference VARCHAR(50);