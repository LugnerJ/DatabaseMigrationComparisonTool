DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    tax_identifier VARCHAR(50),
    website_url VARCHAR(500),
    contact_email VARCHAR(255),
    hq_country VARCHAR(100),
    hq_city VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE organization_departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(50),
    floor_number INTEGER,
    budget NUMERIC(15, 2),
    manager_name VARCHAR(255),
    is_operational BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES organization_departments(dept_id),
    job_title VARCHAR(100),
    performance_score INTEGER
);
CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    linkedin_profile VARCHAR(500),
    years_experience INTEGER,
    certifications TEXT[]
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    org_id INTEGER REFERENCES organizations(org_id),
    project_status VARCHAR(50),
    budget_allocated NUMERIC(15, 2)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    assignment_date DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_rank INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO manager_role;
GRANT SELECT, INSERT, UPDATE ON TABLE organization_departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO manager_role;
GRANT SELECT ON TABLE employee_profiles TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO developer_role;
GRANT developer_role TO analyst_user;
INSERT INTO organizations (org_id, org_name, industry, established_date, tax_identifier, website_url, contact_email, hq_country, hq_city) VALUES (1, 'TechCorp', 'Software', '2000-01-01', 'TC12345', 'https://techcorp.com', 'info@techcorp.com', 'USA', 'San Francisco');
INSERT INTO organization_departments (dept_id, org_id, dept_name, dept_code, floor_number, budget, manager_name, is_operational) VALUES (101, 1, 'Engineering', 'ENG', 5, 500000.00, 'Jane Doe', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title, performance_score) VALUES (1001, 'John', 'Smith', 'john.smith@techcorp.com', '2020-05-15', 85000.00, 101, 'Senior Developer', 95);
INSERT INTO employee_profiles (profile_id, emp_id, bio, skills, linkedin_profile, years_experience, certifications) VALUES (1, 1001, 'Expert software architect', ARRAY['Java', 'SQL', 'Python'], 'https://linkedin.com/in/jsmith', 10, ARRAY['AWS Certified', 'Oracle DB']);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, org_id, project_status, budget_allocated) VALUES (501, 'Cloud Migration', '2023-01-01', '2024-01-01', 1, 1, 'In Progress', 250000.00);
INSERT INTO project_members (member_id, project_id, emp_id, role_assigned, assignment_date) VALUES (10001, 501, 1001, 'Lead Architect', '2023-01-10');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours, actual_hours, priority_rank) VALUES (9001, 501, 'Database Schema Design', 1001, '2023-03-01', FALSE, 40, 35, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours, actual_hours, priority_rank) VALUES (9002, 501, 'API Integration', 1001, '2023-04-01', FALSE, 80, 0, 2);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours, actual_hours, priority_rank) VALUES (9003, 501, 'Unit Testing', 1001, '2023-05-01', FALSE, 60, 0, 3);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours, actual_hours, priority_rank) VALUES (9004, 501, 'Documentation', 1001, '2023-06-01', FALSE, 20, 0, 4);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours, actual_hours, priority_rank) VALUES (9005, 501, 'Security Review', 1001, '2023-07-01', FALSE, 30, 0, 5);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours, actual_hours, priority_rank) VALUES (9006, 501, 'Code Review', 1001, '2023-08-01', FALSE, 25, 0, 6);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours, actual_hours, priority_rank) VALUES (9007, 501, 'QA Testing', 1001, '2023-09-01', FALSE, 50, 0, 7);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours, actual_hours, priority_rank) VALUES (9008, 501, 'Deployment', 1001, '2023-10-01', FALSE, 10, 0, 8);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours, actual_hours, priority_rank) VALUES (9009, 501, 'Post-Launch Support', 1001, '2023-11-01', FALSE, 100, 0, 9);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours, actual_hours, priority_rank) VALUES (9010, 501, 'Backup Strategy', 1001, '2023-12-01', FALSE, 15, 0, 10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_rank VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE organizations ADD COLUMN ceo_name VARCHAR(255);
ALTER TABLE organizations ADD COLUMN annual_revenue NUMERIC(18, 2);
ALTER TABLE organizations ADD COLUMN ticker_symbol VARCHAR(10);
ALTER TABLE organizations ADD COLUMN region VARCHAR(50);
ALTER TABLE organization_departments ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE organization_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN personal_website VARCHAR(500);
ALTER TABLE employee_profiles ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN archival_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN service_level_agreement VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN legacy_system_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN impact_area VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_verification_user VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_template BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_iteration INTEGER;
ALTER TABLE project_tasks ADD COLUMN kanban_column VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN timezone_offset INTEGER;
ALTER TABLE project_tasks ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN performance_impact VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN accessibility_compliant BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN internationalization_ready BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN localization_language VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN access_control_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN encryption_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN retention_period_years INTEGER;
ALTER TABLE project_tasks ADD COLUMN data_source_origin VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN last_sync_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_log_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_retry_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN primary_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN backup_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN stakeholder_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN workflow_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN rejection_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN comment_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN task_color_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN font_style VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN display_order INTEGER;
ALTER TABLE project_tasks ADD COLUMN css_class_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN custom_metadata_tag VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN integration_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN webhook_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN api_version VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN execution_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN container_image_tag VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN kubernetes_namespace VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN replica_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_request_cpu VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resource_request_memory VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resource_limit_cpu VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resource_limit_memory VARCHAR(20)