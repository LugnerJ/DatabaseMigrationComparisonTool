DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS migration_manager;
DROP USER IF EXISTS app_read_only;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences_theme VARCHAR(50),
    language_code CHAR(2),
    timezone_offset INTEGER,
    phone_number VARCHAR(20),
    department VARCHAR(100),
    role_level INTEGER DEFAULT 1,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_rank INTEGER,
    status_code VARCHAR(20),
    is_public BOOLEAN DEFAULT FALSE,
    internal_code UUID DEFAULT gen_random_uuid(),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    join_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permissions_mask INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_title VARCHAR(500),
    task_body TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_score INTEGER,
    tags VARCHAR(255)[],
    category_id INTEGER,
    audit_log TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER migration_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE users_profiles TO migration_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO migration_manager;
GRANT ALL PRIVILEGES ON TABLE project_members TO migration_manager;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO migration_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_manager;

GRANT SELECT ON TABLE users_profiles TO app_read_only;
GRANT SELECT ON TABLE projects TO app_read_only;
GRANT SELECT ON TABLE project_members TO app_read_only;
GRANT SELECT ON TABLE project_tasks TO app_read_only;

ALTER TABLE users_profiles ADD COLUMN internal_note VARCHAR(1000);
ALTER TABLE users_profiles ADD COLUMN backup_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN preferred_currency VARCHAR(3);
ALTER TABLE users_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN registration_ip VARCHAR(45);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN category_tags VARCHAR(255)[];
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE projects ADD COLUMN archived_date TIMESTAMP WITH TIME ZONE;

ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN location_data VARCHAR(255);

INSERT INTO users_profiles (username, email, bio) VALUES ('admin_root', 'admin@example.com', 'System administrator account');
INSERT INTO projects (project_name, owner_id) VALUES ('Initial System Setup', 1);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Database Migration Initialization', 1);

UPDATE users_profiles SET role_level = 10 WHERE username = 'admin_root';
UPDATE projects SET status_code = 'ACTIVE' WHERE project_name = 'Initial System Setup';
UPDATE project_tasks SET priority_level = 'HIGH' WHERE task_title = 'Database Migration Initialization';

CREATE INDEX idx_user_email ON users_profiles(email);
CREATE INDEX idx_project_status ON projects(status_code);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_members_user ON project_members(user_id);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);

COMMENT ON TABLE users_profiles IS 'Stores all user identity and profile information';
COMMENT ON TABLE projects IS 'Tracks project metadata and lifecycle';
COMMENT ON TABLE project_members IS 'Links users to projects for collaborative work';
COMMENT ON TABLE project_tasks IS 'Granular task list for project execution';

ALTER TABLE users_profiles ADD COLUMN meta_data_field_a VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN meta_data_field_b VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN meta_data_field_c VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN meta_data_field_d VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_log_ref VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN external_sync_id VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN task_metadata TEXT;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_factor NUMERIC(3,2);
ALTER TABLE project_tasks ADD COLUMN client_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN next_action_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN encryption_key_ref VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN impact_analysis_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN time_tracking_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN board_column_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN auto_complete_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN custom_field_1 VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN custom_field_2 VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN custom_field_3 VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN custom_field_4 VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN custom_field_5 VARCHAR(255)