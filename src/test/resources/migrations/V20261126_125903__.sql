DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS reporting_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    hired_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_title VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    allocated_hours INTEGER,
    assignment_notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE reporting_user;

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO manager_user;
GRANT developer_role TO dev_user;
GRANT reporting_user TO report_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON users TO developer_role;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_effort INTEGER;
ALTER TABLE task_comments ADD COLUMN severity_rating INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billable BOOLEAN;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_index INTEGER;
ALTER TABLE task_comments ADD COLUMN reference_url TEXT;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN audit_timestamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN task_category VARCHAR(50);
ALTER TABLE users ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN version_number INTEGER;
ALTER TABLE departments ADD COLUMN creation_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE users ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN;
ALTER TABLE task_comments ADD COLUMN approved_by_manager BOOLEAN;
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE users ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN quality_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN operational_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN adjustment_reason TEXT;
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE project_assignments ADD COLUMN effective_date DATE;
ALTER TABLE users ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN board_approved BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE task_comments ADD COLUMN deleted_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN audit_log_ref VARCHAR(255);
ALTER TABLE users ADD COLUMN office_seat_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN automated_test_ref VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN business_unit_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE users ADD COLUMN remote_work_eligible BOOLEAN;
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE users ADD COLUMN direct_report_to INTEGER;
ALTER TABLE projects ADD COLUMN compliance_req_met BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN architecture_review_required BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE departments ADD COLUMN reporting_line_manager VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN project_phase_id INTEGER;
ALTER TABLE users ADD COLUMN skill_set_profile TEXT;
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN error_code_ref VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edited_timestamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN workflow_template_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE users ADD COLUMN account_expiry_date DATE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE task_comments ADD COLUMN platform_source VARCHAR(50);
ALTER TABLE departments ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN service_level_agreement_id INTEGER;
ALTER TABLE users ADD COLUMN login_attempts_count INTEGER;
ALTER TABLE projects ADD COLUMN access_control_list_ref VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN validation_rules_ref VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN archival_status VARCHAR(20)