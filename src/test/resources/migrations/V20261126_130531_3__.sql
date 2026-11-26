DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_data VARCHAR(1024),
    department_code INTEGER,
    access_level INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description VARCHAR(2048),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    priority_rank INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    performance_score INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_details VARCHAR(4096),
    due_date DATE,
    assigned_to INTEGER REFERENCES users(user_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_effort INTEGER,
    actual_effort INTEGER,
    complexity_score INTEGER,
    tag_list VARCHAR(512),
    audit_log VARCHAR(2048)
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
ALTER TABLE users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(50);
ALTER TABLE users ADD COLUMN IF NOT EXISTS preferences VARCHAR(512);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_ref_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS parent_task_id INTEGER;
INSERT INTO users (username, email, access_level) VALUES ('admin_user', 'admin@example.com', 9);
INSERT INTO users (username, email, access_level) VALUES ('dev_user', 'dev@example.com', 5);
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'in-progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Data Sync Beta', 75000.50, 'planned');
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'Initial Schema Setup', 3);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'Data Validation', 5);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (2, 'API Integration', 8);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (2, 'Security Hardening', 10);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'Documentation', 2);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (2, 'Frontend UI', 6);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'Testing Phase', 7);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (2, 'Deployment Pipeline', 4);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'Cleanup', 1);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (2, 'Monitoring Setup', 5);
ALTER TABLE users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS status_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_ids VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS security_token VARCHAR(128);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS notes VARCHAR(1024);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_notes VARCHAR(2048);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_updated_by VARCHAR(100);
ALTER TABLE users ADD COLUMN IF NOT EXISTS locale VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS fiscal_year INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS certification_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS recurrence_rule VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_cost NUMERIC(12, 2);
ALTER TABLE users ADD COLUMN IF NOT EXISTS bio_text VARCHAR(4096);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS stakeholders VARCHAR(1024);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS contract_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachments_ref VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS avatar_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS metadata_json VARCHAR(4096);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS department_assignment VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS block_reason VARCHAR(1024);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS auto_trigger_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_provider VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS vacation_start DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reminder_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS workflow_state VARCHAR(50);
ALTER TABLE users ADD COLUMN IF NOT EXISTS failed_login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_assessment VARCHAR(2048);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_granted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_matrix_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_id INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS objective_statement VARCHAR(4096);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_gate_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS environment_target VARCHAR(100);
ALTER TABLE users ADD COLUMN IF NOT EXISTS password_expiry TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS regulatory_standard VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS manager_approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS ticket_ref_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS impact_analysis VARCHAR(2048);
ALTER TABLE users ADD COLUMN IF NOT EXISTS user_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS completion_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS project_role_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_log_summary VARCHAR(1024);
ALTER TABLE users ADD COLUMN IF NOT EXISTS timezone_offset INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS validation_log VARCHAR(4096);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS escalation_level INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN IF NOT EXISTS is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS reporting_currency VARCHAR(5);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS skill_tags VARCHAR(1024);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_received VARCHAR(4096);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS auto_archive_date DATE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_phase VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS internal_audit_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS final_review_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS social_media_link VARCHAR(512);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS active_status_indicator VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS technical_notes VARCHAR(4096);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS source_git_branch VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS account_created_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_scope VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_end_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS cross_project_dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS log_performance_stats VARCHAR(1024)