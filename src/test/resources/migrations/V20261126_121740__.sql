DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_meta;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL UNIQUE,
    head_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    dept_id INTEGER REFERENCES departments(id),
    status TEXT DEFAULT 'active',
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_meta (
    project_id INTEGER PRIMARY KEY REFERENCES projects(id),
    tags TEXT[],
    metadata_json TEXT,
    priority INTEGER DEFAULT 1,
    review_date TIMESTAMP
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role TEXT NOT NULL,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    details TEXT,
    category TEXT,
    priority_level INTEGER
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO users (username, email, dept_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users (username, email, dept_id) VALUES ('bob', 'bob@company.com', 2);
INSERT INTO projects (title, description, owner_id, budget) VALUES ('Migration Alpha', 'Database Migration Project', 1, 50000.00);
INSERT INTO project_meta (project_id, tags, metadata_json, priority) VALUES (1, ARRAY['db', 'sql'], '{"version": "1.0"}', 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (1, 'Setup Schema', 1, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (1, 'Update Users', 2, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (1, 'Cleanup', 1, 3);
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN office_location TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE users ADD COLUMN theme_preference TEXT DEFAULT 'dark';
ALTER TABLE projects ADD COLUMN priority_label TEXT DEFAULT 'medium';
ALTER TABLE project_meta ADD COLUMN last_synced TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN manager_email TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN nickname TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN category_type TEXT;
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_meta ADD COLUMN audit_log_ref TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN visibility_level TEXT DEFAULT 'private';
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE users ADD COLUMN employment_type TEXT;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_meta ADD COLUMN configuration_string TEXT;
ALTER TABLE project_tasks ADD COLUMN workflow_state TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE users ADD COLUMN access_level INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN region_code TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE projects ADD COLUMN security_clearance TEXT;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_meta ADD COLUMN backup_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN reference_url TEXT;
ALTER TABLE projects ADD COLUMN company_owner TEXT;
ALTER TABLE users ADD COLUMN authentication_method TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email TEXT;
ALTER TABLE users ADD COLUMN custom_settings_text TEXT;
ALTER TABLE project_members ADD COLUMN team_role_group TEXT;
ALTER TABLE project_meta ADD COLUMN internal_note TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score NUMERIC(4, 2);
ALTER TABLE projects ADD COLUMN status_code INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE departments ADD COLUMN contact_number TEXT;
ALTER TABLE project_tasks ADD COLUMN impact_factor INTEGER;
ALTER TABLE projects ADD COLUMN development_stage TEXT;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN onboarding_status TEXT;
ALTER TABLE project_meta ADD COLUMN data_encryption_key TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE projects ADD COLUMN funding_source TEXT;
ALTER TABLE users ADD COLUMN time_zone TEXT;
ALTER TABLE departments ADD COLUMN region_name TEXT;
ALTER TABLE project_tasks ADD COLUMN error_report TEXT;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE users ADD COLUMN mailing_address TEXT;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_meta ADD COLUMN log_retention_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN issue_tracking_id TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN recovery_email TEXT;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_meta ADD COLUMN encryption_algorithm TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_details TEXT;
ALTER TABLE projects ADD COLUMN external_id TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id TEXT;
ALTER TABLE project_tasks ADD COLUMN task_type TEXT;
ALTER TABLE projects ADD COLUMN phase_name TEXT;
ALTER TABLE users ADD COLUMN primary_role TEXT;
ALTER TABLE project_members ADD COLUMN project_participation_status TEXT;
ALTER TABLE project_meta ADD COLUMN environment_info TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_region TEXT;
ALTER TABLE users ADD COLUMN alternate_phone TEXT;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE project_tasks ADD COLUMN escalation_path TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0