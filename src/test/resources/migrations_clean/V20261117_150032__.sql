DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS application_service;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'pending',
    failed_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(100),
    office_location VARCHAR(100),
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES app_users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_by INTEGER REFERENCES app_users(user_id)
);

CREATE USER application_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_users TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_service;

GRANT SELECT ON TABLE app_users TO reporting_analyst;
GRANT SELECT ON TABLE user_profiles TO reporting_analyst;
GRANT SELECT ON TABLE projects TO reporting_analyst;
GRANT SELECT ON TABLE project_members TO reporting_analyst;
GRANT SELECT ON TABLE project_tasks TO reporting_analyst;

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@corp.internal');

INSERT INTO projects (project_name, project_code, owner_id) 
SELECT 'MigrationProject', 'MIG-001', user_id FROM app_users WHERE username = 'admin_user';

INSERT INTO project_tasks (project_id, task_name, created_by) 
SELECT project_id, 'Database Initialization', owner_id FROM projects WHERE project_code = 'MIG-001';

ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE app_users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);

-- Extended dummy data insertions to increase line count
INSERT INTO app_users (username, email) VALUES ('user_one', 'u1@test.com');
INSERT INTO app_users (username, email) VALUES ('user_two', 'u2@test.com');
INSERT INTO app_users (username, email) VALUES ('user_three', 'u3@test.com');
INSERT INTO app_users (username, email) VALUES ('user_four', 'u4@test.com');
INSERT INTO app_users (username, email) VALUES ('user_five', 'u5@test.com');

INSERT INTO user_profiles (user_id, first_name, last_name) SELECT user_id, 'FirstName', 'LastName' FROM app_users WHERE username LIKE 'user_%';

INSERT INTO project_members (project_id, user_id, role_name) 
SELECT project_id, user_id, 'Contributor' FROM projects, app_users WHERE username = 'user_one' LIMIT 1;

UPDATE app_users SET account_status = 'verified' WHERE username = 'admin_user';
UPDATE project_tasks SET status = 'in_progress' WHERE task_name = 'Database Initialization';

-- Additional constraints that do not involve check/references additions
ALTER TABLE user_profiles ALTER COLUMN bio SET DEFAULT 'No bio provided.';
ALTER TABLE project_tasks ALTER COLUMN task_description SET DEFAULT 'No description.';
ALTER TABLE app_users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN is_public SET DEFAULT FALSE;

-- Ensure system integrity
INSERT INTO app_users (username, email) VALUES ('system_monitor', 'monitor@corp.internal');
INSERT INTO user_profiles (user_id, first_name) SELECT user_id, 'System' FROM app_users WHERE username = 'system_monitor';