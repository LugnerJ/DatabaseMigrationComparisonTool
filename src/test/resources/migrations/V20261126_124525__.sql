DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS data_analyst;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    timezone VARCHAR(50),
    language_code VARCHAR(10),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget NUMERIC(15, 2),
    CONSTRAINT fk_owner FOREIGN KEY (owner_id) REFERENCES users(user_id)
);

CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL UNIQUE,
    tags TEXT[],
    category VARCHAR(100),
    is_public BOOLEAN DEFAULT FALSE,
    version_number INTEGER,
    created_by VARCHAR(100),
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER,
    CONSTRAINT fk_project_tasks FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assignee FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    CONSTRAINT fk_proj FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_usr FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE user_profiles ADD COLUMN theme_preference VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN internal_notes TEXT;
ALTER TABLE project_metadata ADD COLUMN archive_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN permissions_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_line_manager VARCHAR(100);

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@internal.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
INSERT INTO projects (owner_id, project_name, status) VALUES (1, 'Initial Migration Project', 'Active');
INSERT INTO project_metadata (project_id, category) VALUES (1, 'Infrastructure');
INSERT INTO project_tasks (project_id, task_description, priority_label) VALUES (1, 'Setup DB schemas', 'High');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Owner');

INSERT INTO users (username, email) VALUES ('analyst_01', 'analyst@internal.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Data', 'Analyst');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Viewer');

UPDATE users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE projects SET budget = 50000.00 WHERE project_name = 'Initial Migration Project';
UPDATE project_tasks SET estimated_hours = 10 WHERE task_description = 'Setup DB schemas';
UPDATE user_profiles SET theme_preference = 'dark' WHERE user_id = 1;
UPDATE project_metadata SET tags = ARRAY['migration', 'setup', 'init'] WHERE project_id = 1;
UPDATE project_assignments SET permissions_level = 5 WHERE role_name = 'Owner';
UPDATE project_assignments SET permissions_level = 1 WHERE role_name = 'Viewer';

ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE user_profiles ALTER COLUMN language_code SET DEFAULT 'en-US';
ALTER TABLE project_metadata ALTER COLUMN version_number SET DEFAULT 1;

VACUUM ANALYZE users;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks;
VACUUM ANALYZE project_assignments;
VACUUM ANALYZE project_metadata;
VACUUM ANALYZE user_profiles;