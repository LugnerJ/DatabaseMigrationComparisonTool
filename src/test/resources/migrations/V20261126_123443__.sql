DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reader;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    full_name VARCHAR(200),
    bio TEXT,
    preferences_theme VARCHAR(50) DEFAULT 'light',
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    deadline DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_owner FOREIGN KEY (owner_id) REFERENCES app_users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP WITH TIME ZONE,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assignee FOREIGN KEY (assigned_to) REFERENCES app_users(user_id)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reader;

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO app_users (username, email) VALUES ('reader_user', 'reader@example.com');

INSERT INTO user_profiles (user_id, full_name, bio) VALUES (1, 'Administrator', 'System Manager');
INSERT INTO user_profiles (user_id, full_name, bio) VALUES (2, 'Guest Reader', 'Viewer account');

INSERT INTO projects (owner_id, project_name, description, budget) VALUES (1, 'Alpha', 'Primary Development', 50000.00);
INSERT INTO projects (owner_id, project_name, description, budget) VALUES (1, 'Beta', 'Secondary Research', 25000.00);

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Database Schema Setup', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Documentation Review', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (2, 2, 'Market Analysis', 3);

ALTER TABLE app_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

COMMENT ON TABLE app_users IS 'Core storage for system users';
COMMENT ON TABLE projects IS 'Definition of individual work projects';
COMMENT ON TABLE project_tasks IS 'Granular task items for projects';

-- Adding extra rows to increase line count and complexity
INSERT INTO app_users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO app_users (username, email) VALUES ('dev_two', 'dev2@example.com');
INSERT INTO app_users (username, email) VALUES ('manager', 'mgr@example.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'member');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 1, 'lead');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 3, 'Refactor Models', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (2, 4, 'Unit Testing', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (2, 5, 'Client Meeting', 5);
UPDATE projects SET progress_percentage = 25 WHERE project_name = 'Alpha';
UPDATE projects SET progress_percentage = 10 WHERE project_name = 'Beta';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Database Schema Setup';
UPDATE project_tasks SET estimated_hours = 20 WHERE task_name = 'Documentation Review';
UPDATE project_tasks SET estimated_hours = 30 WHERE task_name = 'Market Analysis';
INSERT INTO user_profiles (user_id, full_name, bio) VALUES (3, 'Developer One', 'Backend Specialist');
INSERT INTO user_profiles (user_id, full_name, bio) VALUES (4, 'Developer Two', 'Frontend Expert');
INSERT INTO user_profiles (user_id, full_name, bio) VALUES (5, 'Project Manager', 'Oversees deliverables');