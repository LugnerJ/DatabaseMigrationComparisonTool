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
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    profile_data VARCHAR(1000),
    preferred_language VARCHAR(10),
    timezone VARCHAR(50),
    department_code INTEGER,
    security_level INTEGER DEFAULT 1,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP,
    display_name VARCHAR(255)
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
    priority_level INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    is_archived BOOLEAN DEFAULT FALSE,
    external_reference VARCHAR(100),
    tags VARCHAR(500)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permissions_mask INTEGER,
    assigned_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assignee_id INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    task_status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_blocking BOOLEAN DEFAULT FALSE,
    parent_task_id INTEGER REFERENCES project_tasks(task_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_modified_by INTEGER REFERENCES users(user_id),
    audit_log TEXT,
    category_label VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
INSERT INTO users (username, email, display_name) VALUES ('admin_root', 'admin@system.local', 'System Administrator');
INSERT INTO projects (name, description, budget) VALUES ('Migration Alpha', 'Initial database migration sequence', 50000.00);
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Setup Schema', 'Define tables and users');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Define Permissions', 'Grant access to application user');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Validate Constraints', 'Check referential integrity');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Cleanup', 'Remove temporary staging tables');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Finalize Logs', 'Initialize audit trail');
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50) DEFAULT 'NORMAL';
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN oauth_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN external_id VARCHAR(50);
ALTER TABLE users ADD COLUMN secret_key VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE users ADD COLUMN salt VARCHAR(128);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN workflow_state VARCHAR(50);
ALTER TABLE users ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN review_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN work_ratio NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE users ADD COLUMN session_timeout INTEGER DEFAULT 3600;
ALTER TABLE projects ADD COLUMN operating_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE users ADD COLUMN registration_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN lead_manager VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN effort_units VARCHAR(20);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN impact_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN report_to_user_id INTEGER;
ALTER TABLE users ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_tasks_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN legal_terms_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_start_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN location_site VARCHAR(100);
ALTER TABLE users ADD COLUMN recovery_phrase_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN storage_bucket_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE users ADD COLUMN account_locked_reason TEXT;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_members ADD COLUMN remote_worker BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN current_org_id INTEGER;
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity_rating INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN default_view_config TEXT;
ALTER TABLE project_tasks ADD COLUMN automation_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN skill_set_tags VARCHAR(500);
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sprint_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN assigned_department VARCHAR(100);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_points INTEGER;
ALTER TABLE project_members ADD COLUMN cost_center_billing VARCHAR(50);
ALTER TABLE users ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN employment_type VARCHAR(50)