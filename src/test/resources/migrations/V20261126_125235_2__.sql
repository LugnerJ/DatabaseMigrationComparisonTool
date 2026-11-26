DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_guest;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0,
    security_level INTEGER DEFAULT 1
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code CHAR(2),
    profile_picture_url VARCHAR(500),
    preferences_theme VARCHAR(20) DEFAULT 'light',
    notification_enabled BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES app_users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    due_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER,
    status VARCHAR(50) DEFAULT 'draft',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_guest WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_guest;

INSERT INTO app_users (username, email, security_level) VALUES ('admin_user', 'admin@corp.com', 10);
INSERT INTO app_users (username, email, security_level) VALUES ('guest_user', 'guest@corp.com', 1);

INSERT INTO projects (owner_id, project_name, description, status) VALUES (1, 'Alpha', 'Primary Development', 'active');

INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'System', 'Administrator', 'Infrastructure Manager');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (2, 'Generic', 'Guest', 'External Auditor');

INSERT INTO project_members (project_id, user_id, role_name, is_manager) VALUES (1, 1, 'Lead', TRUE);

INSERT INTO project_tasks (project_id, assigned_to, title, description, status) VALUES (1, 1, 'Database Migration', 'Migrating schema to PG 16', 'in-progress');

ALTER TABLE app_users ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

CREATE INDEX idx_users_username ON app_users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_profiles_user ON user_profiles(user_id);

UPDATE app_users SET last_updated_by = 'migration_script' WHERE username = 'admin_user';
UPDATE projects SET version_tag = 'v1.0.0' WHERE project_name = 'Alpha';
UPDATE project_tasks SET priority_label = 'high' WHERE title = 'Database Migration';

INSERT INTO app_users (username, email) VALUES ('dev_user_01', 'dev01@corp.com');
INSERT INTO app_users (username, email) VALUES ('dev_user_02', 'dev02@corp.com');
INSERT INTO app_users (username, email) VALUES ('dev_user_03', 'dev03@corp.com');
INSERT INTO app_users (username, email) VALUES ('dev_user_04', 'dev04@corp.com');
INSERT INTO app_users (username, email) VALUES ('dev_user_05', 'dev05@corp.com');
INSERT INTO app_users (username, email) VALUES ('qa_user_01', 'qa01@corp.com');
INSERT INTO app_users (username, email) VALUES ('qa_user_02', 'qa02@corp.com');

INSERT INTO projects (owner_id, project_name) VALUES (3, 'Beta');
INSERT INTO projects (owner_id, project_name) VALUES (4, 'Gamma');

INSERT INTO project_tasks (project_id, title) VALUES (2, 'Fix Bugs');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Refactor');

INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 3, 'Dev');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 4, 'Dev');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 5, 'Dev');

UPDATE app_users SET account_status = 'pending' WHERE user_id > 2;

CREATE INDEX idx_tasks_status ON project_tasks(status);
CREATE INDEX idx_users_status ON app_users(account_status);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_members_role ON project_members(role_name);

ALTER TABLE app_users ADD COLUMN internal_code UUID DEFAULT gen_random_uuid();
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

UPDATE project_tasks SET is_flagged = TRUE WHERE actual_hours > 40;

INSERT INTO app_users (username, email) VALUES ('intern_01', 'intern01@corp.com');
INSERT INTO user_profiles (user_id, first_name) VALUES (9, 'Temporary');

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_guest;

ALTER TABLE app_users ADD COLUMN department VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);

UPDATE app_users SET department = 'IT' WHERE username LIKE 'dev%';
UPDATE app_users SET department = 'QA' WHERE username LIKE 'qa%';

INSERT INTO projects (owner_id, project_name) VALUES (1, 'Delta');

ALTER TABLE projects ADD COLUMN secret_key TEXT;
UPDATE projects SET secret_key = 'ENCRYPTED_VALUE_99' WHERE project_name = 'Delta';

COMMIT;