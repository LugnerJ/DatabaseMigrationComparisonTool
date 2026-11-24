DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    profile_bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    login_count INTEGER DEFAULT 0,
    user_metadata JSON
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id INTEGER NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    deadline TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'draft',
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(10) UNIQUE
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE
);
INSERT INTO users (username, email, profile_bio) VALUES ('admin_user', 'admin@example.com', 'System administrator');
INSERT INTO projects (project_name, owner_id, project_code) VALUES ('Alpha Project', 1, 'ALPHA01');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initial Setup', 5);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE project_members_membership_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO migration_app_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
INSERT INTO users (username, email) VALUES ('dev_user_1', 'dev1@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_2', 'dev2@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_3', 'dev3@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_4', 'dev4@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_5', 'dev5@example.com');
INSERT INTO projects (project_name, owner_id, project_code) VALUES ('Beta Project', 2, 'BETA02');
INSERT INTO projects (project_name, owner_id, project_code) VALUES ('Gamma Project', 3, 'GAMMA03');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Design Phase');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Documentation');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Architecture');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Review');
UPDATE users SET login_count = 10 WHERE username = 'admin_user';
UPDATE projects SET status = 'active' WHERE project_code = 'ALPHA01';
UPDATE project_tasks SET completed = TRUE WHERE priority = 5;
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 3, 'manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 5, 'contributor');
ALTER TABLE users ADD COLUMN theme VARCHAR(20) DEFAULT 'light';
ALTER TABLE users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE users ADD COLUMN security_answer TEXT;
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN deployment_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN icebox BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN git_branch VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
INSERT INTO users (username, email) VALUES ('test_user_01', 'test01@example.com');
INSERT INTO users (username, email) VALUES ('test_user_02', 'test02@example.com');
INSERT INTO users (username, email) VALUES ('test_user_03', 'test03@example.com');
INSERT INTO users (username, email) VALUES ('test_user_04', 'test04@example.com');
INSERT INTO users (username, email) VALUES ('test_user_05', 'test05@example.com');
INSERT INTO projects (project_name, owner_id, project_code) VALUES ('Delta Project', 6, 'DELTA04');
INSERT INTO projects (project_name, owner_id, project_code) VALUES ('Epsilon Project', 7, 'EPSILON05');
INSERT INTO project_tasks (project_id, title) VALUES (4, 'Unit Testing');
INSERT INTO project_tasks (project_id, title) VALUES (4, 'Integration Testing');
INSERT INTO project_tasks (project_id, title) VALUES (5, 'Deployment');
INSERT INTO project_tasks (project_id, title) VALUES (5, 'Handover');
UPDATE users SET is_active = FALSE WHERE username LIKE 'test%';
UPDATE projects SET is_archived = TRUE WHERE project_code = 'DELTA04';
UPDATE project_tasks SET icebox = TRUE WHERE title = 'Unit Testing';