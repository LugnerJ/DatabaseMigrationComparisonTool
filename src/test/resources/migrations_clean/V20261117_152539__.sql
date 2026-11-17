DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS application_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    department_id INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(50),
    address TEXT,
    bio TEXT,
    salary_grade SMALLINT,
    manager_id INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id),
    priority INTEGER,
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    complexity INTEGER,
    hours_estimated INTEGER,
    hours_actual INTEGER,
    parent_task_id INTEGER REFERENCES tasks(task_id),
    created_by INTEGER REFERENCES users(user_id),
    updated_at TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    assigned_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE ROLE application_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
INSERT INTO users (username, email, full_name, job_title) VALUES ('admin_user', 'admin@corp.com', 'System Admin', 'Architect');
INSERT INTO projects (project_name, project_code, budget, status) VALUES ('Migration Project', 'MIG-001', 50000.00, 'Active');
INSERT INTO tasks (project_id, task_name, complexity) VALUES (1, 'Schema Design', 5);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration plan created');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead Developer');
ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN category_code VARCHAR(10);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
INSERT INTO users (username, email, full_name, job_title) VALUES ('dev_user', 'dev@corp.com', 'Dev User', 'Developer');
INSERT INTO projects (project_name, project_code, budget, status) VALUES ('Internal Tooling', 'TOOL-001', 10000.00, 'Planning');
INSERT INTO tasks (project_id, task_name, complexity) VALUES (2, 'Setup Auth', 3);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Auth implementation started');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 2, 'Junior Dev');
ALTER TABLE users ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE users ADD COLUMN authentication_token TEXT;
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN last_contribution_date DATE;
ALTER TABLE projects ADD COLUMN objective_summary TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN flagged_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE tasks ADD COLUMN original_due_date TIMESTAMP;
ALTER TABLE users ADD COLUMN secret_phrase TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN effort_variance NUMERIC(5,2);
ALTER TABLE users ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skills_required TEXT[];
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(30);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_check BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN metadata_info TEXT;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_timestamp TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_start_time TIME;
ALTER TABLE projects ADD COLUMN recurring_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN setup_template_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN test_coverage_pct NUMERIC(5,2);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE project_assignments ADD COLUMN work_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_summary TEXT;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN workflow_state VARCHAR(50);
ALTER TABLE tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN service_level_agreement_days INTEGER;
ALTER TABLE tasks ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE projects ADD COLUMN kpi_goal_value NUMERIC(12,2);
ALTER TABLE tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN content_checksum VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN reference_link TEXT;
ALTER TABLE users ADD COLUMN migration_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_template_task BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN auto_generated_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE tasks ADD COLUMN validation_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN public_key_fingerprint TEXT;
ALTER TABLE projects ADD COLUMN is_sensitive BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN task_order_index INTEGER;
ALTER TABLE task_comments ADD COLUMN approved_by_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN location_code VARCHAR(10)