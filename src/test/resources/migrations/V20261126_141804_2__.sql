DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_app_user;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    internal_ref_code INTEGER
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES app_users (user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER NOT NULL,
    status_code INTEGER DEFAULT 1,
    priority_level INTEGER DEFAULT 0,
    CONSTRAINT fk_owner FOREIGN KEY (owner_id) REFERENCES app_users (user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES app_users (user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    task_name VARCHAR(255) NOT NULL,
    details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT fk_assigned FOREIGN KEY (assigned_to) REFERENCES app_users (user_id)
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;

INSERT INTO app_users (username, email, internal_ref_code) VALUES ('admin_user', 'admin@internal.com', 9999);
INSERT INTO app_users (username, email, internal_ref_code) VALUES ('dev_user', 'dev@internal.com', 8888);

INSERT INTO projects (project_name, description, budget, owner_id) VALUES ('Database Migration Project', 'Optimizing the core data layer', 50000.00, 1);
INSERT INTO projects (project_name, description, budget, owner_id) VALUES ('UI Refresh', 'Updating frontend components', 25000.00, 2);

INSERT INTO project_tasks (project_id, task_name, details, estimated_hours) VALUES (1, 'Initial Schema Setup', 'Define tables for users and projects', 10);
INSERT INTO project_tasks (project_id, task_name, details, estimated_hours) VALUES (1, 'Permission Review', 'Granting roles to users', 5);
INSERT INTO project_tasks (project_id, task_name, details, estimated_hours) VALUES (2, 'Design Mockups', 'Create initial Figma files', 20);
INSERT INTO project_tasks (project_id, task_name, details, estimated_hours) VALUES (2, 'CSS Implementation', 'Write main styles', 40);

INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'John', 'Doe', 'Senior System Architect');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (2, 'Jane', 'Smith', 'Lead Developer');

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Lead');

UPDATE app_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status_code = 2 WHERE project_name = 'Database Migration Project';

ALTER TABLE app_users ADD COLUMN department_id INTEGER;
ALTER TABLE app_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE app_users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);