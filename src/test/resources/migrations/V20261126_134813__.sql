DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0,
    account_status VARCHAR(20) DEFAULT 'verified'
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code CHAR(2),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    is_template BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    can_edit BOOLEAN DEFAULT TRUE,
    is_manager BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    complexity_score INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN classification_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(512);
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
INSERT INTO projects (owner_id, title, description) VALUES (1, 'Initial Migration Project', 'Setup of database structures');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Define Tables', 'done');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Create Users', 'done');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Grant Permissions', 'done');
UPDATE users SET is_active = TRUE WHERE username = 'admin';
UPDATE project_tasks SET actual_hours = 2 WHERE task_name = 'Define Tables';
UPDATE project_tasks SET actual_hours = 1 WHERE task_name = 'Create Users';
UPDATE project_tasks SET actual_hours = 1 WHERE task_name = 'Grant Permissions';
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE user_profiles ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(500);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE users ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN linked_social_account VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN location_code VARCHAR(10);
ALTER TABLE users ADD COLUMN temporary_lockout BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN lockout_reason TEXT;
ALTER TABLE user_profiles ADD COLUMN department_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN visibility_setting VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN last_accessed TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mfa_secret VARCHAR(100);
ALTER TABLE projects ADD COLUMN access_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_last_changed TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN primary_responsibility VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN estimated_start_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN actual_end_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_charter_text TEXT;
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_level_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN emergency_phone VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN actual_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN steering_committee_members VARCHAR(500);
ALTER TABLE users ADD COLUMN account_expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_rework BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_theme VARCHAR(50) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN status_report_frequency VARCHAR(20);
ALTER TABLE project_members ADD COLUMN full_time_equivalent_ratio NUMERIC(3, 2);
ALTER TABLE user_profiles ADD COLUMN office_building VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN desk_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE users ADD COLUMN audit_logging_level VARCHAR(20) DEFAULT 'info';
ALTER TABLE projects ADD COLUMN project_type_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN risk_mitigation_plan TEXT;
ALTER TABLE user_profiles ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN financial_fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN investment_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN approved_by_user_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE project_tasks ADD COLUMN final_delivery_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category_id INTEGER;
ALTER TABLE users ADD COLUMN migration_status VARCHAR(50);
ALTER TABLE users ADD COLUMN migration_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN legacy_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN total_subtasks INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_phase_name VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN technical_debt_note TEXT;
ALTER TABLE projects ADD COLUMN client_segment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(10);
ALTER TABLE users ADD COLUMN last_password_reset_ip VARCHAR(50);
ALTER TABLE project_members ADD COLUMN report_to_user_id INTEGER REFERENCES users(user_id)