DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    biography TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_level INTEGER,
    tags VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    permissions_level INTEGER
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    assigned_by INTEGER REFERENCES users(user_id),
    notes TEXT
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO application_user;
GRANT SELECT ON users TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON tasks TO report_user;
GRANT SELECT ON project_members TO report_user;
GRANT SELECT ON task_assignments TO report_user;
ALTER TABLE users ADD COLUMN IF NOT EXISTS middle_name VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS office_location VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS hire_date DATE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS salary_grade INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS employee_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_reference VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS severity VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS resolution_summary TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS issue_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS verification_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS qa_approved BOOLEAN;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS deployment_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS contract_start_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS contract_end_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS notification_settings VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_key VARCHAR(500);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS last_activity TIMESTAMP;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS suspension_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS review_score INTEGER;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS estimated_completion_date TIMESTAMP;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS actual_completion_date TIMESTAMP;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS time_spent_total INTEGER;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS efficiency_rating INTEGER;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS quality_score INTEGER;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS feedback_received TEXT;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS manager_feedback TEXT;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS status_update_timestamp TIMESTAMP;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS archivable BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS review_needed BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS flagged_for_review BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS resource_category VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS project_phase_reference VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS internal_log_id VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS security_clearance_level INTEGER;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS remote_access_allowed BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS device_id_binding VARCHAR(255);
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS workstation_id VARCHAR(255);
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS authorized_by_user_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS access_duration_days INTEGER;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS emergency_access_flag BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS compliance_verified BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS documentation_link TEXT;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS version_tag VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS sync_status VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS last_sync_time TIMESTAMP;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS data_partition_key INTEGER;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS shard_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS replica_set_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS ttl_expiry_date TIMESTAMP;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS cleanup_policy_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS record_origin_system VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS external_reference_id VARCHAR(255);
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS migration_id VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS schema_version VARCHAR(20)