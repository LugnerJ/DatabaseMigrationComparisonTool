DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_editor;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50),
    department VARCHAR(100),
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    employee_code VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    complexity INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    visibility_level INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;
GRANT SELECT ON projects TO task_editor;
GRANT SELECT, INSERT, UPDATE ON tasks TO task_editor;
GRANT SELECT, INSERT ON task_comments TO task_editor;
INSERT INTO users (username, email, role_name) VALUES ('admin', 'admin@example.com', 'admin');
INSERT INTO users (username, email, role_name) VALUES ('manager_user', 'pm@example.com', 'manager');
INSERT INTO users (username, email, role_name) VALUES ('editor_user', 'editor@example.com', 'editor');
INSERT INTO projects (name, description, status) VALUES ('Alpha Project', 'Initial development phase', 'in-progress');
INSERT INTO projects (name, description, status) VALUES ('Beta Project', 'Research and design phase', 'planned');
INSERT INTO projects (name, description, status) VALUES ('Gamma Project', 'Maintenance and patching', 'active');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Setup Database', 'completed');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Configure Server', 'pending');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Design Mockups', 'in-progress');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Review Specs', 'pending');
INSERT INTO tasks (project_id, title, status) VALUES (3, 'Patch Bugs', 'in-progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Waiting for hardware');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 3, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (3, 3, 'Maintainer');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone VARCHAR(30);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN version VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INTEGER DEFAULT 100;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN git_branch VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimation_point INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_email VARCHAR(255);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN external_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_logo VARCHAR(500);
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_office_location VARCHAR(200);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE tasks ADD COLUMN effort_estimate_days DECIMAL(5,2);
ALTER TABLE users ADD COLUMN employee_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN time_zone_offset INTEGER;
ALTER TABLE users ADD COLUMN work_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE tasks ADD COLUMN root_cause_analysis TEXT;
ALTER TABLE tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN security_rating INTEGER;
ALTER TABLE projects ADD COLUMN access_control_list TEXT;
ALTER TABLE tasks ADD COLUMN workflow_state VARCHAR(50);
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_end_date DATE;
ALTER TABLE users ADD COLUMN profile_summary TEXT;
ALTER TABLE users ADD COLUMN notification_preferences TEXT;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_visibility_mode VARCHAR(20);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN kpi_threshold DECIMAL(10,4);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE users ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE users ADD COLUMN salary_band VARCHAR(20);
ALTER TABLE tasks ADD COLUMN priority_score DECIMAL(5,2);
ALTER TABLE tasks ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score DECIMAL(3,2);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN sunset_date DATE;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN environment_vars TEXT;
ALTER TABLE tasks ADD COLUMN build_version VARCHAR(50);
ALTER TABLE tasks ADD COLUMN test_coverage_pct DECIMAL(5,2);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(20);
ALTER TABLE users ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE users ADD COLUMN office_building VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_points INTEGER;
ALTER TABLE tasks ADD COLUMN assignee_notes TEXT;
ALTER TABLE tasks ADD COLUMN due_time TIME;
ALTER TABLE task_comments ADD COLUMN tags_list TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(12,2);
ALTER TABLE projects ADD COLUMN customer_segment VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE users ADD COLUMN team_id INTEGER;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN release_id INTEGER;
ALTER TABLE projects ADD COLUMN reporting_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN color_label VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN is_active_status BOOLEAN DEFAULT TRUE;