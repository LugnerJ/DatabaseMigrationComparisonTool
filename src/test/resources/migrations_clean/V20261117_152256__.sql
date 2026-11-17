DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'user'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
INSERT INTO users (username, email, role) VALUES ('admin', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev1', 'dev1@corp.com', 'developer');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Migration Alpha', 'Internal DB refactor', 50000.00, 'active');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Cloud Sync', 'Syncing nodes', 120000.00, 'pending');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup Schema', 1, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'User Migration', 2, 40);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Node config', 1, 10);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting schema work.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Working on index optimization.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Reviewing user triggers.');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (1, 2, 'Support');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (2, 2, 'Lead');
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN metadata TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'private';
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE users ADD COLUMN profile_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN weekly_hours_limit INTEGER DEFAULT 40;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN risk_factor INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'dark';
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'internal';
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN automated_test_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE tasks ADD COLUMN regression_suite_link VARCHAR(500);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE users ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sequence_order INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN git_username VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE projects ADD COLUMN custom_properties TEXT;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE tasks ADD COLUMN effort_units VARCHAR(20);
ALTER TABLE users ADD COLUMN notification_preferences TEXT;
ALTER TABLE project_assignments ADD COLUMN reporting_to INTEGER;
ALTER TABLE projects ADD COLUMN team_id INTEGER;
ALTER TABLE tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE users ADD COLUMN access_logs TEXT;
ALTER TABLE project_assignments ADD COLUMN task_load_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN primary_tech_stack VARCHAR(100);
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE users ADD COLUMN bio_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_subtask BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN office_address VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN skills_utilized TEXT;
ALTER TABLE projects ADD COLUMN dependency_graph TEXT;
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN performance_impact VARCHAR(20);
ALTER TABLE users ADD COLUMN user_agent_history TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN error_logs TEXT;
ALTER TABLE users ADD COLUMN status_message VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN vacation_balance INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_ids INTEGER[];
ALTER TABLE users ADD COLUMN remote_work_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN appraisal_score INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN ticket_id VARCHAR(50);
ALTER TABLE users ADD COLUMN anniversary_date DATE;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE users ADD COLUMN salary_band VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN review_cycle VARCHAR(20)