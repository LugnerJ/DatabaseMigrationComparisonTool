DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS teams;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_data VARCHAR(255)
);

CREATE TABLE teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    team_id INTEGER NOT NULL REFERENCES teams(team_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'member',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON teams TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON team_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app;

GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON teams TO reporting_user;
GRANT SELECT ON team_members TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(64);
ALTER TABLE projects ALTER COLUMN name SET DATA TYPE VARCHAR(250);
ALTER TABLE tasks ALTER COLUMN title SET DATA TYPE VARCHAR(250);
ALTER TABLE task_comments ALTER COLUMN content SET DATA TYPE TEXT;
ALTER TABLE projects ALTER COLUMN description SET DATA TYPE TEXT;
ALTER TABLE team_members ALTER COLUMN role SET DATA TYPE VARCHAR(64);
ALTER TABLE users ALTER COLUMN profile_data SET DATA TYPE VARCHAR(300);
ALTER TABLE teams ALTER COLUMN team_name SET DATA TYPE VARCHAR(120);
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET DEFAULT nextval('project_assignments_assignment_id_seq');
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 2;
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE team_members ALTER COLUMN joined_at SET DEFAULT CURRENT_DATE;
ALTER TABLE users ALTER COLUMN created_at SET DEFAULT NOW();
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE tasks ALTER COLUMN created_at SET DEFAULT NOW();
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT NOW();
ALTER TABLE teams ALTER COLUMN created_at SET DEFAULT NOW();
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT NOW();
ALTER TABLE users ALTER COLUMN user_id SET DEFAULT nextval('users_user_id_seq');
ALTER TABLE teams ALTER COLUMN team_id SET DEFAULT nextval('teams_team_id_seq');
ALTER TABLE projects ALTER COLUMN project_id SET DEFAULT nextval('projects_project_id_seq');
ALTER TABLE tasks ALTER COLUMN task_id SET DEFAULT nextval('tasks_task_id_seq');
ALTER TABLE task_comments ALTER COLUMN comment_id SET DEFAULT nextval('task_comments_comment_id_seq');
ALTER TABLE team_members ALTER COLUMN member_id SET DEFAULT nextval('team_members_member_id_seq');
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE teams ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(100);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN visibility VARCHAR(20);
ALTER TABLE teams ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE tasks ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN verification_token VARCHAR(256);
ALTER TABLE teams ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN audit_log TEXT;
ALTER TABLE tasks ADD COLUMN attachments_path VARCHAR(500);
ALTER TABLE users ADD COLUMN password_hash VARCHAR(256);
ALTER TABLE teams ADD COLUMN project_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN workflow_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN related_task_id INTEGER;
ALTER TABLE users ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE teams ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE users ADD COLUMN social_links TEXT;
ALTER TABLE teams ADD COLUMN mission_statement TEXT;
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE users ADD COLUMN language_pref VARCHAR(10);
ALTER TABLE teams ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE users ADD COLUMN account_tier VARCHAR(20) DEFAULT 'free';
ALTER TABLE teams ADD COLUMN parent_team_id INTEGER;
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE users ADD COLUMN settings_json TEXT;
ALTER TABLE teams ADD COLUMN contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE teams ADD COLUMN metadata_data TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verification_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE teams ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE users ADD COLUMN timezone_offset INTEGER DEFAULT 0;
ALTER TABLE teams ADD COLUMN billing_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN last_password_reset TIMESTAMP WITH TIME ZONE;
ALTER TABLE teams ADD COLUMN logo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN quality_score NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN theme_setting VARCHAR(20) DEFAULT 'light';
ALTER TABLE teams ADD COLUMN founder_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE teams ADD COLUMN growth_stage VARCHAR(50);
ALTER TABLE projects ADD COLUMN setup_complete BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN template_used BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE teams ADD COLUMN foundation_date DATE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users ADD COLUMN display_name VARCHAR(100);
ALTER TABLE teams ADD COLUMN channel_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE tasks ADD COLUMN board_column_id INTEGER;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE teams ADD COLUMN collaboration_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE users ADD COLUMN privacy_settings TEXT;
ALTER TABLE teams ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500)