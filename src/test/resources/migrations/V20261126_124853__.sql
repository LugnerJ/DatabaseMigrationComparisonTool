DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    performance_rating INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER,
    project_id INTEGER,
    role_description VARCHAR(255),
    assigned_date DATE
);
CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    log_event VARCHAR(255),
    event_timestamp TIMESTAMP WITH TIME ZONE,
    user_context VARCHAR(100),
    ip_address VARCHAR(45)
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (3, 'HR', 'Chicago', 150000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, performance_rating, job_title) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00, 5, 'Senior Dev');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, performance_rating, job_title) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 88000.00, 4, 'Junior Dev');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, performance_rating, job_title) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 75000.00, 3, 'Analyst');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (1, 'Alpha Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (2, 'Beta Refactor', '2023-06-01', '2024-06-01', 'Pending', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, deadline) VALUES (1, 1, 'Schema Design', 40, 35, '2023-02-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, deadline) VALUES (2, 1, 'Data Import', 80, 0, '2023-04-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, deadline) VALUES (3, 2, 'UI Cleanup', 120, 10, '2023-09-01 17:00:00');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, assigned_date) VALUES (1, 101, 1, 'Lead Architect', '2023-01-02');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, assigned_date) VALUES (2, 102, 1, 'Database Developer', '2023-01-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, assigned_date) VALUES (3, 103, 2, 'Marketing Consultant', '2023-06-10');
INSERT INTO audit_logs (log_id, log_event, event_timestamp, user_context, ip_address) VALUES (1, 'Table Created', CURRENT_TIMESTAMP, 'admin', '127.0.0.1');
INSERT INTO audit_logs (log_id, log_event, event_timestamp, user_context, ip_address) VALUES (2, 'User Created', CURRENT_TIMESTAMP, 'admin', '127.0.0.1');
INSERT INTO audit_logs (log_id, log_event, event_timestamp, user_context, ip_address) VALUES (3, 'Initial Data Load', CURRENT_TIMESTAMP, 'admin', '127.0.0.1');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE employees RENAME COLUMN performance_rating TO internal_rating;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_summary TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN daily_standup_time TIME;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN cloud_resource_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_fragment VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_reference_number VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN off_boarding_status VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN error_code INTEGER;
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE projects ADD COLUMN release_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN effort_complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automated_test_coverage NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN task_completion_rate NUMERIC(5,2);
ALTER TABLE departments ADD COLUMN cost_allocation_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN technical_debt_indicator BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_tag VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN git_branch_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN time_off_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certificate_list TEXT;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_frequency_goal VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_level_id INTEGER;
ALTER TABLE employees ADD COLUMN active_directory_guid VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN architectural_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_assignments ADD COLUMN weekly_capacity_hours INTEGER;
ALTER TABLE employees ADD COLUMN primary_skill_set VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_requirement VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN verification_step_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN employee_type_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE projects ADD COLUMN sunset_date DATE;
ALTER TABLE project_tasks ADD COLUMN source_code_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN vacation_approval_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN medical_clearance_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE projects ADD COLUMN infrastructure_cost_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN design_doc_link VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN internal_project_role_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_directory_visibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN organizational_unit_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN prototype_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_access_level VARCHAR(20)