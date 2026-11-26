DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data TEXT,
    preferred_language CHAR(5),
    timezone TEXT DEFAULT 'UTC',
    account_status TEXT DEFAULT 'pending',
    bio TEXT,
    avatar_url TEXT,
    phone_number TEXT,
    address_line_1 TEXT,
    address_line_2 TEXT,
    city TEXT,
    postal_code TEXT,
    country_code CHAR(2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT,
    department TEXT,
    client_name TEXT,
    priority_level INTEGER DEFAULT 1,
    visibility_scope TEXT,
    archived BOOLEAN DEFAULT FALSE,
    version_label TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    permissions_mask INTEGER,
    assigned_region TEXT,
    notes TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status TEXT DEFAULT 'todo',
    priority TEXT DEFAULT 'normal',
    dependency_task_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    task_category TEXT,
    is_milestone BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0
);
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System administrator account');
INSERT INTO users (username, email, bio) VALUES ('manager_user', 'manager@example.com', 'Project manager account');
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Cloud Migration', 'Migrating legacy systems', 50000.00);
INSERT INTO project_tasks (project_id, title, assigned_to, status) VALUES (1, 'Database Schema Redesign', 2, 'in-progress');
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
ALTER TABLE users ADD COLUMN last_updated_by TEXT;
ALTER TABLE users ADD COLUMN verification_token TEXT;
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN password_reset_token TEXT;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN ip_address TEXT;
ALTER TABLE users ADD COLUMN user_agent TEXT;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN employment_type TEXT;
ALTER TABLE users ADD COLUMN salary_grade TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE users ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email TEXT;
ALTER TABLE projects ADD COLUMN phase_name TEXT;
ALTER TABLE projects ADD COLUMN risks_summary TEXT;
ALTER TABLE projects ADD COLUMN resource_allocation_notes TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_ref TEXT;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN external_reference_id TEXT;
ALTER TABLE project_tasks ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN quality_gate_status TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment_target TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_effort_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurring_pattern TEXT;
ALTER TABLE project_tasks ADD COLUMN next_run_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN log_file_url TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_code TEXT;
ALTER TABLE project_tasks ADD COLUMN workflow_state TEXT;
ALTER TABLE project_tasks ADD COLUMN legacy_system_id TEXT;
ALTER TABLE project_tasks ADD COLUMN migration_status TEXT;
ALTER TABLE project_tasks ADD COLUMN data_migration_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN source_node_id TEXT;
ALTER TABLE project_tasks ADD COLUMN destination_node_id TEXT;
ALTER TABLE project_tasks ADD COLUMN sync_token TEXT;
ALTER TABLE project_tasks ADD COLUMN retry_limit INTEGER DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN owner_team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_process TEXT;
ALTER TABLE project_tasks ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN retention_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archive_requested_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN audit_log_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN cloud_provider_id TEXT;
ALTER TABLE project_tasks ADD COLUMN region_id TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_strategy TEXT;
ALTER TABLE project_tasks ADD COLUMN canary_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN rollback_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN rollback_plan_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN compliance_level TEXT;
ALTER TABLE project_tasks ADD COLUMN data_classification TEXT;
ALTER TABLE project_tasks ADD COLUMN sensitivity_label TEXT;
ALTER TABLE project_tasks ADD COLUMN pii_contained BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN audit_frequency TEXT;
ALTER TABLE project_tasks ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN policy_compliance_status TEXT;
ALTER TABLE project_tasks ADD COLUMN exception_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN expiry_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN owner_contact_email TEXT;
ALTER TABLE project_tasks ADD COLUMN notification_pref TEXT;
ALTER TABLE project_tasks ADD COLUMN alert_threshold INTEGER DEFAULT 90;
ALTER TABLE project_tasks ADD COLUMN report_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN visibility_tags TEXT;
ALTER TABLE project_tasks ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN technical_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN devops_engineer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN security_officer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN q_a_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN ux_designer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN business_analyst_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN architect_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN infrastructure_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN network_admin_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN cloud_architect_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN compliance_officer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN product_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN scrum_master_id INTEGER