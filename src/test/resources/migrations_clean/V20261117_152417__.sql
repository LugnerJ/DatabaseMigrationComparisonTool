DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS reporter_user;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporter_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    active_status BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    department_id INTEGER
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    head_of_department_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    owner_id INTEGER REFERENCES employees(employee_id),
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_title VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    effective_start DATE,
    effective_end DATE
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT ON employees TO reporter_user;
GRANT SELECT ON projects TO reporter_user;
GRANT SELECT ON project_tasks TO reporter_user;

INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 'Manager');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 'Developer');
INSERT INTO projects (project_name, priority_level, owner_id) VALUES ('Alpha Phase', 1, 1);
INSERT INTO project_tasks (task_title, status) VALUES ('Initial setup', 'Pending');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN severity_rating INTEGER;
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_milestones ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE project_assignments ADD COLUMN workload_factor NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN primary_role_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN workspace_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_reference_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN platform_source VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN encryption_metadata TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_testing_results TEXT;
ALTER TABLE project_milestones ADD COLUMN audit_timestamp TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN manager_approval_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_rights_mask INTEGER;
ALTER TABLE project_members ADD COLUMN system_role_id INTEGER;
ALTER TABLE company_departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE company_departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE project_assignments ADD COLUMN secondary_project_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN biometric_id_hash VARCHAR(256);
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(4, 2);
ALTER TABLE projects ADD COLUMN public_facing_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN git_commit_hash VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN thread_depth INTEGER;
ALTER TABLE project_milestones ADD COLUMN phase_identifier VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN gatekeeper_id INTEGER;
ALTER TABLE project_members ADD COLUMN remote_access_enabled BOOLEAN;
ALTER TABLE project_members ADD COLUMN device_id_binding VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN maintenance_window_time TIME;
ALTER TABLE company_departments ADD COLUMN resource_group_identifier VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN shift_pattern_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN preference_language_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN legal_contract_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_list_json TEXT;
ALTER TABLE project_tasks ADD COLUMN time_tracking_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN mentioned_user_ids VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN attachment_storage_path VARCHAR(500);
ALTER TABLE project_milestones ADD COLUMN required_resource_count INTEGER;
ALTER TABLE project_milestones ADD COLUMN documentation_reviewed_at TIMESTAMP;
ALTER TABLE project_members ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE project_members ADD COLUMN session_timeout_duration INTEGER;
ALTER TABLE company_departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN organizational_chart_ref VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN vacation_overlap_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_lead_indicator BOOLEAN;
ALTER TABLE employees ADD COLUMN payroll_bank_account_mask VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market_sector VARCHAR(100);
ALTER TABLE projects ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN retest_required_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN task_complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_analysis_result VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN read_by_user_ids VARCHAR(500);
ALTER TABLE project_milestones ADD COLUMN next_milestone_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN critical_path_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN temporary_access_expiry TIMESTAMP;
ALTER TABLE project_members ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE company_departments ADD COLUMN energy_consumption_data TEXT;
ALTER TABLE project_assignments ADD COLUMN daily_standup_participation BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN scrum_role_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN training_completion_date DATE;
ALTER TABLE projects ADD COLUMN legacy_system_id INTEGER;
ALTER TABLE projects ADD COLUMN client_support_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_status_flag BOOLEAN;
ALTER TABLE task_comments ADD COLUMN edit_history_count INTEGER;
ALTER TABLE task_comments ADD COLUMN pinned_status BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN regulatory_compliance_tag VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN approval_signature_data TEXT;
ALTER TABLE project_members ADD COLUMN network_zone_id INTEGER;
ALTER TABLE project_members ADD COLUMN proxy_user_id INTEGER;
ALTER TABLE company_departments ADD COLUMN backup_contact_person_id INTEGER;
ALTER TABLE company_departments ADD COLUMN building_access_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN travel_requirement_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN expense_reimbursement_rate NUMERIC(5, 2);