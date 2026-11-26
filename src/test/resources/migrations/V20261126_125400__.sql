DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;
CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    preferences_data TEXT,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'draft',
    manager_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    priority_score INTEGER DEFAULT 0,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[]
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER DEFAULT 0,
    department VARCHAR(200),
    access_level INTEGER DEFAULT 1
);
CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    key_name VARCHAR(255),
    key_value TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    version_number INTEGER DEFAULT 1,
    is_encrypted BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(1000) NOT NULL,
    task_description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    assigned_to INTEGER REFERENCES users_auth(user_id),
    difficulty_rating INTEGER DEFAULT 1,
    notes TEXT,
    category VARCHAR(255)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    review_status VARCHAR(100) DEFAULT 'pending',
    commentary TEXT
);
INSERT INTO users_auth (username, email) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO projects (project_id, project_name, budget, status) VALUES (1, 'Alpha Initiative', 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Infrastructure Setup', FALSE);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_manager;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS phone_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hours_spent NUMERIC(10, 2);
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE users_auth ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_id VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS department_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS clearance_level INTEGER DEFAULT 0;
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_group VARCHAR(200);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS job_title VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS verification_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_log_ref VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS contract_ref VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS source_system VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_path VARCHAR(2000);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resource_group VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS external_id VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS cost_center VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS owner_id VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS status_flags INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS maintenance_window_start TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS execution_log TEXT;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS profile_image_url VARCHAR(2000);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS reporting_line_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS data_schema_version VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS remote_tracking_id VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS ticket_ref VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS language_pref VARCHAR(10);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS time_zone_offset INTERVAL;
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS compression_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS performance_metrics_data TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS legacy_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS retry_count INTEGER DEFAULT 0;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS employment_type VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS validity_range_start TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS manager_approval_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_scope VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_type VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS security_question_encoded TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS security_token VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS validity_range_end TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS session_id VARCHAR(255)