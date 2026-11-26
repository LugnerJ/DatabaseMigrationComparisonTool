DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(200),
    assigned_date DATE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(employee_id),
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(100),
    hours_allocated INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON project_tasks TO staff_role;
GRANT staff_role TO analyst_user;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@corp.com', '2020-01-01', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Bob', 'Jones', 'bob@corp.com', '2021-05-15', 72000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@corp.com', '2022-03-10', 65000.00);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (10, 'Engineering', 'Building A', 500000.00, 1);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (20, 'Marketing', 'Building B', 250000.00, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (100, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (101, 'Mobile App', '2023-06-01', '2024-06-01', 'Planning', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completed) VALUES (1, 100, 'Setup Server', 1, '2023-02-01', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completed) VALUES (2, 100, 'Database Schema', 3, '2023-03-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completed) VALUES (3, 101, 'UI Design', 2, '2023-08-01', FALSE);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Initial server setup complete.', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Working on table normalization.', 3);
INSERT INTO project_assignments (project_id, employee_id, role_title, hours_allocated) VALUES (100, 1, 'Lead', 40);
INSERT INTO project_assignments (project_id, employee_id, role_title, hours_allocated) VALUES (100, 3, 'Developer', 80);
INSERT INTO project_assignments (project_id, employee_id, role_title, hours_allocated) VALUES (101, 2, 'Designer', 60);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE department_staff ADD COLUMN is_temporary BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE departments ADD COLUMN region_code INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance INTEGER;
ALTER TABLE projects ADD COLUMN complexity_factor REAL;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5,2);
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN contractual_obligation_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN execution_order INTEGER;
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN blocker_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN metadata_blob TEXT;
ALTER TABLE departments ADD COLUMN access_card_prefix VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN payroll_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN automated_test_result VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN ip_address_origin VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_access_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN weekly_max_hours INTEGER;
ALTER TABLE employees ADD COLUMN language_proficiency TEXT;
ALTER TABLE projects ADD COLUMN project_manager_override BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN time_spent_mins INTEGER;
ALTER TABLE task_comments ADD COLUMN emoji_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE project_assignments ADD COLUMN project_role_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN archivation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_rate_override NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN board_column_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN formatting_style VARCHAR(50);
ALTER TABLE departments ADD COLUMN climate_control_zone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN team_grouping VARCHAR(50);
ALTER TABLE employees ADD COLUMN travel_preference VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE project_assignments ADD COLUMN project_sequence_num INTEGER;
ALTER TABLE employees ADD COLUMN volunteer_activity VARCHAR(200);
ALTER TABLE projects ADD COLUMN regulatory_body_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN custom_field_data TEXT;
ALTER TABLE task_comments ADD COLUMN source_application VARCHAR(100);
ALTER TABLE departments ADD COLUMN parking_zone_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN resource_sharing_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN tenure_award_date DATE;
ALTER TABLE projects ADD COLUMN fiscal_quarter_active VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN last_accessed_by VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN validation_stamp VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_zone_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_internal_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN career_path_label VARCHAR(100);
ALTER TABLE projects ADD COLUMN global_impact_scale INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN public_view_flag BOOLEAN DEFAULT TRUE;