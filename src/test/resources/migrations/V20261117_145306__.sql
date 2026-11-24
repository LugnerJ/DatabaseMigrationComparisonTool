DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS reporter_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget_allocation INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    account_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    full_name TEXT,
    bio TEXT,
    phone_number TEXT,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planning',
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_path TEXT,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE USER reporter_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON users TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
GRANT SELECT ON task_comments TO analyst_role;
GRANT SELECT ON task_attachments TO analyst_role;

GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON users TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON tasks TO manager_role;
GRANT ALL PRIVILEGES ON project_assignments TO manager_role;
GRANT ALL PRIVILEGES ON task_comments TO manager_role;
GRANT ALL PRIVILEGES ON task_attachments TO manager_role;

GRANT analyst_role TO reporter_user;

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_score NUMERIC(5,2);
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN temporary_token TEXT;
ALTER TABLE departments ADD COLUMN is_headquarters BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE user_profiles ADD COLUMN preferred_language TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE task_attachments ADD COLUMN file_size_bytes BIGINT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE users ADD COLUMN employee_type TEXT;
ALTER TABLE projects ADD COLUMN audit_log_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER REFERENCES users(user_id);
ALTER TABLE user_profiles ADD COLUMN mailing_address TEXT;
ALTER TABLE project_assignments ADD COLUMN participation_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE task_attachments ADD COLUMN mime_type TEXT;
ALTER TABLE departments ADD COLUMN division_code TEXT;
ALTER TABLE users ADD COLUMN password_reset_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_start DATE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_attachments ADD COLUMN checksum_hash TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id TEXT;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE user_profiles ADD COLUMN social_handle TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_end DATE;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE task_attachments ADD COLUMN storage_provider TEXT;
ALTER TABLE departments ADD COLUMN manager_name TEXT;
ALTER TABLE users ADD COLUMN session_timeout_mins INTEGER;
ALTER TABLE projects ADD COLUMN budget_currency TEXT;
ALTER TABLE tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN skills_list TEXT;
ALTER TABLE project_assignments ADD COLUMN note_remarks TEXT;
ALTER TABLE task_comments ADD COLUMN edit_history_log TEXT;
ALTER TABLE task_attachments ADD COLUMN access_rights TEXT;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE users ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_short_name TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE project_assignments ADD COLUMN approved_by_user_id INTEGER REFERENCES users(user_id);
ALTER TABLE task_comments ADD COLUMN visibility_mode TEXT;
ALTER TABLE task_attachments ADD COLUMN uploader_ip TEXT;
ALTER TABLE departments ADD COLUMN site_capacity INTEGER;
ALTER TABLE users ADD COLUMN secondary_email TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN board_column_index INTEGER;
ALTER TABLE user_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE project_assignments ADD COLUMN custom_meta_data TEXT;
ALTER TABLE task_comments ADD COLUMN spam_score NUMERIC(3,2);
ALTER TABLE task_attachments ADD COLUMN compression_type TEXT;
ALTER TABLE departments ADD COLUMN operational_status TEXT;
ALTER TABLE users ADD COLUMN security_question_answer TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE tasks ADD COLUMN effort_units TEXT;
ALTER TABLE user_profiles ADD COLUMN department_alias TEXT;
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(4,1);
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN thumbnail_preview_url TEXT;
ALTER TABLE departments ADD COLUMN sector_type TEXT;
ALTER TABLE users ADD COLUMN auth_provider TEXT;
ALTER TABLE projects ADD COLUMN complexity_rating TEXT;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN education_background TEXT;
ALTER TABLE project_assignments ADD COLUMN reporting_line_manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER REFERENCES task_comments(comment_id);
ALTER TABLE task_attachments ADD COLUMN security_scan_passed BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region_identifier TEXT;
ALTER TABLE users ADD COLUMN bio_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_type_category TEXT;
ALTER TABLE tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE user_profiles ADD COLUMN license_number TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_id_reference TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN encryption_algorithm TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users ADD COLUMN last_ip_address TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE user_profiles ADD COLUMN job_title_formal TEXT;
ALTER TABLE project_assignments ADD COLUMN task_load_balance_score NUMERIC(5,2);
ALTER TABLE task_comments ADD COLUMN sentiment_analysis_result TEXT;
ALTER TABLE task_attachments ADD COLUMN download_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN building_code TEXT;
ALTER TABLE users ADD COLUMN public_profile_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN data_classification_level TEXT;
ALTER TABLE tasks ADD COLUMN blockers_list TEXT;
ALTER TABLE user_profiles ADD COLUMN certification_list TEXT;
ALTER TABLE project_assignments ADD COLUMN weekly_max_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN last_modified_by_id INTEGER REFERENCES users(user_id);
ALTER TABLE task_attachments ADD COLUMN retention_policy_date DATE;