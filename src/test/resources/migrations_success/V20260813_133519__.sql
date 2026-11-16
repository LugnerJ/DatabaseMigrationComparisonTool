DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_details;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS alice_admin;
DROP USER IF EXISTS bob_worker;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE task_details (
    detail_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    complexity_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    commenter_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER alice_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO alice_admin;
GRANT analyst_role TO bob_worker;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE task_details ADD COLUMN last_reviewed_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE projects ADD COLUMN managed_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE task_details ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE task_details ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_factor VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE task_details ADD COLUMN reviewer_comments TEXT;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE employees ADD COLUMN office_id INTEGER;
ALTER TABLE task_details ADD COLUMN audit_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_exists BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE task_details ADD COLUMN validation_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN deadline_extension_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN sender_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_details ADD COLUMN priority_override BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN urgency_flag VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE task_details ADD COLUMN technical_debt_index INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE project_assignments ADD COLUMN bonus_multiplier NUMERIC(3, 2);
ALTER TABLE task_details ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN legal_compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE task_details ADD COLUMN qa_pass_date DATE;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE task_comments ADD COLUMN mentioned_user_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_role_description TEXT;
ALTER TABLE task_details ADD COLUMN final_approval_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE task_comments ADD COLUMN hidden_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_unit_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN internal_note TEXT;
ALTER TABLE task_details ADD COLUMN complexity_multiplier NUMERIC(4, 2);
ALTER TABLE project_tasks ADD COLUMN workflow_state VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN platform_source VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE departments ADD COLUMN external_partner_id INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE task_details ADD COLUMN test_coverage_pct NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN labels_metadata TEXT;
ALTER TABLE task_comments ADD COLUMN is_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE task_details ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimation_methodology VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN emoji_reaction VARCHAR(20);
ALTER TABLE projects ADD COLUMN closure_date DATE;
ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100);
ALTER TABLE task_details ADD COLUMN last_modified_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE task_comments ADD COLUMN resolution_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN tax_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN primary_contact_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_details ADD COLUMN debug_log_link TEXT;
ALTER TABLE project_tasks ADD COLUMN task_type_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN comment_priority VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN secondary_budget_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_allocation_pct INTEGER;
ALTER TABLE task_details ADD COLUMN completion_status_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER REFERENCES task_comments(comment_id);
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN web_portal_url TEXT;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_frequency VARCHAR(20);
ALTER TABLE task_details ADD COLUMN review_cycle_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE task_comments ADD COLUMN system_event_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_group_id INTEGER;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN bank_account_details TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_details ADD COLUMN severity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE task_comments ADD COLUMN author_timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN fiscal_year_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_milestone_id INTEGER;
ALTER TABLE task_details ADD COLUMN feature_flag_dependency VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_internal_note BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status_update_frequency VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_reference_id VARCHAR(50);
ALTER TABLE task_details ADD COLUMN validation_tool_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN last_edit_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN billing_id INTEGER;
ALTER TABLE departments ADD COLUMN logo_image_path TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE project_assignments ADD COLUMN activity_description TEXT;
ALTER TABLE task_details ADD COLUMN automated_test_run_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN moderation_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_group_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_map_path TEXT;
ALTER TABLE employees ADD COLUMN primary_location_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_status VARCHAR(20);
ALTER TABLE task_details ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_code_ref VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN comment_type_id INTEGER;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_emergency_phone VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN resource_group_id INTEGER;
ALTER TABLE task_details ADD COLUMN documentation_completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN parent_category_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_depth INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN head_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN assignment_status VARCHAR(20);
ALTER TABLE task_details ADD COLUMN test_suite_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN issue_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN moderation_by INTEGER REFERENCES employees(emp_id)