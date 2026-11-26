DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    change_type TEXT,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_history TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO users (username, email, role_level) VALUES ('admin_user', 'admin@corp.com', 10);
INSERT INTO users (username, email, role_level) VALUES ('dev_one', 'dev1@corp.com', 5);
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta', 75000.00, 'planning');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup DB', 1, 10);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Schema Migration', 2, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'API Design', 3, 40);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');

ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE task_history ADD COLUMN modified_by_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE tasks ADD COLUMN category TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE users ADD COLUMN preference_theme TEXT;
ALTER TABLE users ADD COLUMN language_code TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocking_status TEXT;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE task_history ADD COLUMN session_id TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN contract_id TEXT;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN qa_status TEXT;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE users ADD COLUMN certifications TEXT;
ALTER TABLE tasks ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email TEXT;
ALTER TABLE users ADD COLUMN social_handle TEXT;
ALTER TABLE users ADD COLUMN job_title TEXT;
ALTER TABLE tasks ADD COLUMN verification_status TEXT;
ALTER TABLE tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE users ADD COLUMN skills TEXT;
ALTER TABLE users ADD COLUMN years_of_experience INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN actual_effort INTEGER;
ALTER TABLE projects ADD COLUMN kickoff_date DATE;
ALTER TABLE projects ADD COLUMN review_date DATE;
ALTER TABLE users ADD COLUMN timezone TEXT;
ALTER TABLE users ADD COLUMN employment_type TEXT;
ALTER TABLE tasks ADD COLUMN attachment_url TEXT;
ALTER TABLE tasks ADD COLUMN priority_label TEXT;
ALTER TABLE projects ADD COLUMN budget_currency TEXT;
ALTER TABLE projects ADD COLUMN project_type TEXT;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users ADD COLUMN account_status TEXT;
ALTER TABLE tasks ADD COLUMN label_color TEXT;
ALTER TABLE tasks ADD COLUMN archieved BOOLEAN;
ALTER TABLE projects ADD COLUMN access_level TEXT;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users ADD COLUMN slack_id TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE tasks ADD COLUMN failure_reason TEXT;
ALTER TABLE projects ADD COLUMN board_type TEXT;
ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
ALTER TABLE users ADD COLUMN is_remote BOOLEAN;
ALTER TABLE users ADD COLUMN home_base TEXT;
ALTER TABLE tasks ADD COLUMN custom_field_data TEXT;
ALTER TABLE tasks ADD COLUMN issue_type TEXT;
ALTER TABLE projects ADD COLUMN cost_center TEXT;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN public_profile_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN notification_preference TEXT;
ALTER TABLE tasks ADD COLUMN visibility_setting TEXT;
ALTER TABLE tasks ADD COLUMN sprint_points INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE users ADD COLUMN last_reviewed_date DATE;
ALTER TABLE users ADD COLUMN contract_expiry DATE;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE tasks ADD COLUMN billing_code TEXT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN outcome_target TEXT;
ALTER TABLE users ADD COLUMN login_attempts INTEGER;
ALTER TABLE users ADD COLUMN lock_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN environment TEXT;
ALTER TABLE tasks ADD COLUMN server_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_impact TEXT;
ALTER TABLE projects ADD COLUMN executive_sponsor TEXT;
ALTER TABLE users ADD COLUMN gender TEXT;
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN phase TEXT;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER