DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    profile_picture_url VARCHAR(500),
    preferred_language VARCHAR(10),
    timezone VARCHAR(50),
    account_status VARCHAR(50),
    reputation_score INTEGER DEFAULT 0,
    is_verified BOOLEAN DEFAULT FALSE,
    registration_ip VARCHAR(45)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    category VARCHAR(100),
    version_label VARCHAR(20)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    notification_preference BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_level INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    progress_percentage INTEGER DEFAULT 0,
    created_by INTEGER REFERENCES users(user_id),
    status_label VARCHAR(50),
    audit_notes TEXT
);
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@system.local', 'System Administrator');
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Alpha Project', 'Initial development phase', 50000.00);
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE users ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE users ADD COLUMN physical_office VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE users ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE users ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN architectural_style VARCHAR(50);
ALTER TABLE projects ADD COLUMN dependency_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_encrypted BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN data_retention_period INTEGER DEFAULT 365;
ALTER TABLE project_tasks ADD COLUMN recurrence_interval VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN next_occurrence TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN sprint_identifier VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN performance_metric_key VARCHAR(100);
ALTER TABLE users ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE users ADD COLUMN preferred_notification_method VARCHAR(20);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_locked_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN secondary_contact_id INTEGER;
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN failure_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN retry_policy VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN service_level_agreement VARCHAR(50);
ALTER TABLE users ADD COLUMN bio_hash VARCHAR(256);
ALTER TABLE users ADD COLUMN avatar_update_date TIMESTAMP;
ALTER TABLE users ADD COLUMN is_managed_by_external_provider BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN legacy_system_migration_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_window_start TIME;
ALTER TABLE projects ADD COLUMN maintenance_window_end TIME;
ALTER TABLE projects ADD COLUMN automated_backup_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN vendor_contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_allocation_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_score NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE users ADD COLUMN notification_muted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_known_location VARCHAR(255);
ALTER TABLE users ADD COLUMN custom_data_profile_key VARCHAR(100);
ALTER TABLE users ADD COLUMN password_expiry_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_segment VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_index INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN environmental_impact_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN attachment_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN link_to_external_spec VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN task_type_code VARCHAR(20)