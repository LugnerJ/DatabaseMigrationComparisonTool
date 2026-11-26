DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    industry TEXT,
    registration_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(id),
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    head_count INTEGER DEFAULT 0,
    location_code TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES system_users(id),
    full_name TEXT,
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(id),
    title TEXT NOT NULL,
    priority INTEGER,
    deadline DATE,
    estimated_hours INTEGER,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES system_users(id),
    role TEXT,
    joined_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES system_users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status TEXT DEFAULT 'todo'
);

INSERT INTO companies (name, industry) VALUES ('TechCorp', 'Software');
INSERT INTO company_departments (company_id, name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO user_profiles (user_id, full_name) VALUES (1, 'Development Admin');
INSERT INTO projects (department_id, title, priority) VALUES (1, 'Migration Project', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Schema Creation', 1);

GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user;

ALTER TABLE companies ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_level TEXT;
ALTER TABLE system_users ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN theme_preference TEXT;
ALTER TABLE company_departments ADD COLUMN region_id INTEGER;
ALTER TABLE companies ADD COLUMN contact_email TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE system_users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE companies ADD COLUMN tax_id TEXT;
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE system_users ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE company_departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE companies ADD COLUMN office_address TEXT;
ALTER TABLE projects ADD COLUMN sprint_name TEXT;
ALTER TABLE project_tasks ADD COLUMN reference_link TEXT;
ALTER TABLE system_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN preferred_language TEXT;
ALTER TABLE company_departments ADD COLUMN manager_name TEXT;
ALTER TABLE companies ADD COLUMN website_url TEXT;
ALTER TABLE projects ADD COLUMN completion_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN external_id TEXT;
ALTER TABLE system_users ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE user_profiles ADD COLUMN display_name TEXT;
ALTER TABLE company_departments ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE companies ADD COLUMN total_employees INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_code TEXT;
ALTER TABLE system_users ADD COLUMN identity_provider TEXT;
ALTER TABLE user_profiles ADD COLUMN backup_email TEXT;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE companies ADD COLUMN legal_entity_type TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_group TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN password_hash TEXT;
ALTER TABLE user_profiles ADD COLUMN bio_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN internal_code TEXT;
ALTER TABLE companies ADD COLUMN foundation_year INTEGER;
ALTER TABLE projects ADD COLUMN phase_name TEXT;
ALTER TABLE project_tasks ADD COLUMN time_spent_hours NUMERIC(5, 2);
ALTER TABLE system_users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN public_profile BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE companies ADD COLUMN headquarter_city TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE system_users ADD COLUMN sso_identifier TEXT;
ALTER TABLE user_profiles ADD COLUMN timezone_offset TEXT;
ALTER TABLE company_departments ADD COLUMN building_name TEXT;
ALTER TABLE companies ADD COLUMN country_code TEXT;
ALTER TABLE projects ADD COLUMN architecture_type TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN custom_theme_data TEXT;
ALTER TABLE user_profiles ADD COLUMN security_question TEXT;
ALTER TABLE company_departments ADD COLUMN division_name TEXT;
ALTER TABLE companies ADD COLUMN parent_company_id INTEGER;
ALTER TABLE projects ADD COLUMN infrastructure_needs TEXT;
ALTER TABLE project_tasks ADD COLUMN tags_array TEXT;
ALTER TABLE system_users ADD COLUMN login_history TEXT;
ALTER TABLE user_profiles ADD COLUMN social_handle TEXT;
ALTER TABLE company_departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE companies ADD COLUMN partner_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN deployment_environment TEXT;
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE system_users ADD COLUMN session_token TEXT;
ALTER TABLE user_profiles ADD COLUMN security_answer_hash TEXT;
ALTER TABLE company_departments ADD COLUMN overhead_percentage NUMERIC(4, 2);
ALTER TABLE companies ADD COLUMN data_retention_policy TEXT;
ALTER TABLE projects ADD COLUMN performance_metrics TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE system_users ADD COLUMN last_ip_address TEXT;
ALTER TABLE user_profiles ADD COLUMN primary_role TEXT;
ALTER TABLE company_departments ADD COLUMN contact_phone TEXT;
ALTER TABLE companies ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN attachments_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN user_group_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN profile_visibility_level INTEGER DEFAULT 0;
ALTER TABLE company_departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE companies ADD COLUMN subscription_type TEXT;
ALTER TABLE projects ADD COLUMN roadmap_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN auto_complete BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN active_directory_sync BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN email_notifications_frequency TEXT;
ALTER TABLE company_departments ADD COLUMN cost_center_id TEXT;
ALTER TABLE companies ADD COLUMN iso_certification_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE system_users ADD COLUMN profile_complete_status BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN profile_picture_id INTEGER;
ALTER TABLE company_departments ADD COLUMN access_restricted BOOLEAN DEFAULT FALSE;
ALTER TABLE companies ADD COLUMN business_model_description TEXT;
ALTER TABLE projects ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE company_departments ADD COLUMN building_management_contact TEXT;
ALTER TABLE companies ADD COLUMN is_international BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN quality_assurance_team_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN final_approval_status BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN account_expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN secondary_contact_name TEXT;
ALTER TABLE company_departments ADD COLUMN equipment_inventory_id INTEGER;
ALTER TABLE companies ADD COLUMN compliance_officer_id INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year_budget_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE system_users ADD COLUMN temporary_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone TEXT