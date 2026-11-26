DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    preferences_theme VARCHAR(50) DEFAULT 'dark',
    profile_bio TEXT,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users_system(user_id),
    department_code VARCHAR(10),
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    external_reference VARCHAR(100),
    created_by INTEGER REFERENCES users_system(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_assigned VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    access_level INTEGER DEFAULT 1,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_system(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    complexity_score INTEGER DEFAULT 1,
    tags TEXT[],
    is_blocked BOOLEAN DEFAULT FALSE,
    blocking_task_id INTEGER,
    version_number INTEGER DEFAULT 1,
    last_modified_by INTEGER REFERENCES users_system(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO users_system (username, email, profile_bio) VALUES ('admin_user', 'admin@internal.org', 'System Administrator');
INSERT INTO projects (project_name, status, priority_level) VALUES ('Alpha Infrastructure', 'active', 5);
INSERT INTO project_tasks (project_id, title, status, complexity_score) VALUES (1, 'Initialize Database', 'completed', 10);
INSERT INTO project_tasks (project_id, title, status, complexity_score) VALUES (1, 'Configure Networking', 'in_progress', 8);
INSERT INTO project_tasks (project_id, title, status, complexity_score) VALUES (1, 'Security Audit', 'pending', 9);
INSERT INTO project_tasks (project_id, title, status, complexity_score) VALUES (1, 'Documentation Review', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, complexity_score) VALUES (1, 'CI/CD Pipeline Setup', 'in_progress', 7);
INSERT INTO project_tasks (project_id, title, status, complexity_score) VALUES (1, 'Backup Strategy', 'pending', 6);
INSERT INTO project_tasks (project_id, title, status, complexity_score) VALUES (1, 'Monitor Integration', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, complexity_score) VALUES (1, 'User Management', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, complexity_score) VALUES (1, 'Load Testing', 'pending', 8);
INSERT INTO project_tasks (project_id, title, status, complexity_score) VALUES (1, 'Compliance Check', 'pending', 9);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS target_audience VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(200);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependencies_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS notification_settings TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS password_expiry DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_gate_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS certification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS login_attempt_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS work_order_number VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS assignment_start_date DATE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS exception_log TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS vacation_start_date DATE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS account_lockout_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_owner_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_path TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS active_contract BOOLEAN DEFAULT TRUE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS public_key_fingerprint VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS phase_gate_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS language_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automation_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS project_manager_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS maintenance_window_start TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS cost_center_id VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS primary_language_iso VARCHAR(5);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS governance_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_hash VARCHAR(256);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS workspace_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS display_format_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS data_sensitivity_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS work_location_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS timezone_offset_seconds INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_url VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_override BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS task_limit INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS date_format_style VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS legal_hold_active BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archival_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255)