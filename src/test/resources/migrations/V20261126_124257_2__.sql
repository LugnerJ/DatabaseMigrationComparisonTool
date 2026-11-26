DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0,
    user_role VARCHAR(50) DEFAULT 'member',
    account_status VARCHAR(20) DEFAULT 'active',
    metadata_info TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_auth(id),
    priority_level INTEGER DEFAULT 1,
    is_archived BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE,
    department_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_auth(id),
    role_in_project VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_user_id INTEGER REFERENCES users_auth(id),
    title VARCHAR(500) NOT NULL,
    task_details TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users_auth(id),
    comment_content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    edit_timestamp TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    assigned_to INTEGER REFERENCES users_auth(id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    priority_order INTEGER,
    notes TEXT
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_auth TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_manager;

GRANT SELECT ON users_auth TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN authentication_token VARCHAR(512);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN department_routing_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_audit_reference VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN theme_preference VARCHAR(30);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);

INSERT INTO users_auth (username, email, user_role, metadata_info) VALUES ('admin_user', 'admin@org.com', 'admin', 'Superuser Account');
INSERT INTO projects (name, description, project_code, manager_id) VALUES ('Alpha Project', 'Core System Implementation', 'ALPHA-001', 1);
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initial Setup', 'completed');

ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE users_auth ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_members ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN escalation_path TEXT;
ALTER TABLE projects ADD COLUMN regional_iso_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE users_auth ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN sensitivity_level INTEGER;

CREATE INDEX idx_project_code ON projects(project_code);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_user_role ON users_auth(user_role);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_member_project ON project_members(project_id);

ALTER TABLE projects ADD COLUMN workflow_state VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE users_auth ADD COLUMN bio_text TEXT;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log_trace TEXT;
ALTER TABLE users_auth ADD COLUMN avatar_url TEXT;
ALTER TABLE task_comments ADD COLUMN read_by_manager BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN billing_cycle_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_units VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE project_members ADD COLUMN manager_approval_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN service_level_agreement_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN encryption_standard VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE users_auth ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE users_auth ADD COLUMN security_question_id INTEGER;
ALTER TABLE task_comments ADD COLUMN interaction_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archival_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_auth ADD COLUMN account_expiry_date DATE;
ALTER TABLE task_comments ADD COLUMN emoji_sentiment VARCHAR(20)