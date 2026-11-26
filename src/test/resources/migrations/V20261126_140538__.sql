DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    content TEXT,
    commented_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON system_users TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_manager;

GRANT SELECT ON system_users TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON task_comments TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;

ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN workload_factor NUMERIC(5, 2);
ALTER TABLE system_users ADD COLUMN employee_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE system_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE system_users ADD COLUMN contact_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN author_ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN team_id INTEGER;
ALTER TABLE system_users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE system_users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blockers_list TEXT;
ALTER TABLE task_comments ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE system_users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN legal_terms_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE system_users ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependencies_text TEXT;
ALTER TABLE task_comments ADD COLUMN external_system_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE system_users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN storage_bucket_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN git_branch_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN pinned_to_top BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN theme_color VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN primary_resource BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skills_required TEXT;
ALTER TABLE system_users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE system_users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN industry_type VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN architecture_design_ref VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE project_assignments ADD COLUMN effective_date DATE;
ALTER TABLE system_users ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN deployment_url TEXT;
ALTER TABLE project_tasks ADD COLUMN log_time_tracking BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN content_hash VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE system_users ADD COLUMN session_timeout_mins INTEGER DEFAULT 30;
ALTER TABLE projects ADD COLUMN archival_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN performance_rating VARCHAR(10);
ALTER TABLE system_users ADD COLUMN manager_user_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE projects ADD COLUMN sla_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN source_code_repository VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN organization_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN formatting_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN status_reason VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE task_comments ADD COLUMN audit_log_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50)