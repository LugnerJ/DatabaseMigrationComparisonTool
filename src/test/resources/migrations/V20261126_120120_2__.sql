DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    failed_login_attempts INTEGER DEFAULT 0,
    department_code VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(100) DEFAULT 'UTC',
    account_status VARCHAR(50),
    security_level INTEGER DEFAULT 1,
    is_admin BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER,
    status VARCHAR(50),
    priority_score INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    category_id INTEGER,
    description TEXT,
    location_zone VARCHAR(100),
    compliance_required BOOLEAN DEFAULT FALSE,
    audit_frequency_days INTEGER,
    internal_ref_id VARCHAR(100)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    assigned_hours_per_week NUMERIC(5, 2),
    work_status VARCHAR(50),
    performance_rating INTEGER,
    notes TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    effort_estimation_hours NUMERIC(10, 2),
    actual_hours_spent NUMERIC(10, 2),
    dependency_task_id INTEGER,
    phase_code VARCHAR(20),
    is_critical BOOLEAN DEFAULT FALSE,
    severity_level VARCHAR(20),
    verification_required BOOLEAN DEFAULT TRUE,
    submitted_by INTEGER REFERENCES users(user_id),
    review_status VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_last_updated TIMESTAMP;
ALTER TABLE users ADD COLUMN login_ip_restriction VARCHAR(50);
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE users ADD COLUMN dark_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN email_notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN temporary_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN permanent_account_id UUID;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_blob BYTEA;
ALTER TABLE projects ADD COLUMN storage_bucket_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN cloud_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN scaling_factor NUMERIC(10, 4);
ALTER TABLE projects ADD COLUMN auto_backup_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN maintenance_window_start TIME;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE project_members ADD COLUMN skill_tags TEXT;
ALTER TABLE project_members ADD COLUMN emergency_contact_info TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN error_log_trace TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN rollback_procedure_text TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_group_id VARCHAR(100);
INSERT INTO users (username, email, account_status) VALUES ('admin_user', 'admin@example.com', 'active');
INSERT INTO projects (project_name, budget) VALUES ('Migration Alpha', 150000.00);
INSERT INTO projects (project_name, budget) VALUES ('Legacy Cleanup', 50000.00);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Initial Schema Setup', 1);
INSERT INTO project_tasks (task_name, project_id) VALUES ('User Migration Script', 1);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Archive Old Records', 2)