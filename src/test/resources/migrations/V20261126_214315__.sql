DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS application_viewer;

CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    phone_number TEXT,
    date_of_birth DATE
);

CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    project_code TEXT UNIQUE,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT
);

CREATE TABLE user_projects (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    project_id INTEGER NOT NULL REFERENCES system_projects(project_id),
    role_name TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES system_projects(project_id),
    title TEXT NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER,
    status TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    author_id INTEGER NOT NULL REFERENCES system_users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    record_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    hours_allocated INTEGER,
    start_date DATE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO application_viewer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_viewer;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO system_projects (project_name, project_code) VALUES ('Alpha', 'PRJ-001'), ('Beta', 'PRJ-002'), ('Gamma', 'PRJ-003');

INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');

ALTER TABLE system_users ADD COLUMN department TEXT;
ALTER TABLE system_projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE system_users ADD COLUMN internal_code TEXT;
ALTER TABLE user_profiles ADD COLUMN address_line1 TEXT;
ALTER TABLE user_profiles ADD COLUMN address_line2 TEXT;
ALTER TABLE user_profiles ADD COLUMN city TEXT;
ALTER TABLE user_profiles ADD COLUMN postal_code TEXT;
ALTER TABLE system_projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN owner_team TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_required TEXT;
ALTER TABLE project_assignments ADD COLUMN complexity_score INTEGER;
ALTER TABLE system_users ADD COLUMN authentication_method TEXT;
ALTER TABLE system_users ADD COLUMN password_last_rotated TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_projects ADD COLUMN region TEXT;
ALTER TABLE system_projects ADD COLUMN client_name TEXT;
ALTER TABLE project_tasks ADD COLUMN external_reference TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_status TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_summary TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact TEXT;
ALTER TABLE user_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE system_projects ADD COLUMN tags TEXT;
ALTER TABLE system_projects ADD COLUMN steering_committee_lead TEXT;
ALTER TABLE project_milestones ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN risks_identified TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE system_users ADD COLUMN preferred_language TEXT;
ALTER TABLE system_projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN phase_name TEXT;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN work_location TEXT;
ALTER TABLE user_profiles ADD COLUMN secondary_email TEXT;
ALTER TABLE user_profiles ADD COLUMN employment_type TEXT;
ALTER TABLE system_users ADD COLUMN last_ip_address TEXT;
ALTER TABLE system_projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_scope TEXT;