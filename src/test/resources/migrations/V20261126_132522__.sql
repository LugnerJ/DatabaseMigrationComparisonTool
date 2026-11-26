DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_groups;
DROP TABLE IF EXISTS organization_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS read_only_analyst;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    phone_number TEXT
);

CREATE TABLE organization_projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT
);

CREATE TABLE project_groups (
    group_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES organization_projects(project_id),
    group_name TEXT,
    leader_id INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES organization_projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_title TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES organization_projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    member_id INTEGER REFERENCES project_members(member_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_analyst;

ALTER TABLE system_users ADD COLUMN last_login_ip TEXT;
ALTER TABLE system_users ADD COLUMN authentication_method TEXT;
ALTER TABLE system_users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE user_profiles ADD COLUMN street_address TEXT;
ALTER TABLE user_profiles ADD COLUMN city TEXT;
ALTER TABLE user_profiles ADD COLUMN postal_code TEXT;
ALTER TABLE organization_projects ADD COLUMN department_code TEXT;
ALTER TABLE organization_projects ADD COLUMN priority_level INTEGER;
ALTER TABLE organization_projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE organization_projects ADD COLUMN project_owner_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN workload_weight INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN assignment_note TEXT;

INSERT INTO system_users (username, email) VALUES ('admin_root', 'admin@internal.corp');
INSERT INTO organization_projects (project_name, budget) VALUES ('Migration Alpha', 50000.00);
INSERT INTO project_tasks (task_description, priority) VALUES ('Initialize Schema', 1);

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO application_manager;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO read_only_analyst;