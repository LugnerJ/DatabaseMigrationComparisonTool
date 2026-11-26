DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    difficulty_score INTEGER DEFAULT 0,
    estimated_hours INTEGER DEFAULT 0,
    created_by INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;

INSERT INTO users (username, email, first_name, last_name) VALUES ('admin', 'admin@sys.local', 'System', 'Admin');
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Alpha', 'Primary Project', 50000.00);
INSERT INTO tasks (project_id, title, details) VALUES (1, 'Database Schema', 'Design the relational structure');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration complete');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Manager');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN completion_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN permissions_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN current_milestone INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(12,2);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(10,2);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN active_session_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN public_viewable BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE project_assignments ADD COLUMN is_active_contract BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE users ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN governance_policy VARCHAR(100);
ALTER TABLE tasks ADD COLUMN log_entry_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN compensation_tier VARCHAR(20);
ALTER TABLE users ADD COLUMN notification_preferences JSON;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE users ADD COLUMN avatar_color VARCHAR(10);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN time_spent NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN engagement_type VARCHAR(50);
ALTER TABLE users ADD COLUMN legacy_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN operational_cost NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN automated_test_result BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN exit_interview_score INTEGER;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_graph_nodes JSON;
ALTER TABLE project_assignments ADD COLUMN access_expiry_date DATE;
ALTER TABLE users ADD COLUMN account_locked_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN board_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_factor NUMERIC(4,2);
ALTER TABLE project_assignments ADD COLUMN team_id INTEGER;
ALTER TABLE users ADD COLUMN password_history_list TEXT[];
ALTER TABLE projects ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN archive_reason VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN resource_group_id INTEGER;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN wiki_link TEXT;
ALTER TABLE tasks ADD COLUMN attachment_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN login_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN workflow_state VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN certification_requirements TEXT;