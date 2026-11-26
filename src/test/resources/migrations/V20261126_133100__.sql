DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_bob;
DROP ROLE IF EXISTS app_user_alice;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    bio TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    phone_number VARCHAR(20),
    department VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'pending',
    priority INTEGER DEFAULT 1,
    created_by INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_in_project VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    difficulty_level INTEGER,
    category VARCHAR(50),
    tags TEXT[]
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER app_user_alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_bob WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON user_profiles TO developer_role;

GRANT manager_role TO app_user_alice;
GRANT developer_role TO app_user_bob;

INSERT INTO user_profiles (username, email, bio) VALUES ('alice', 'alice@example.com', 'System Administrator');
INSERT INTO user_profiles (username, email, bio) VALUES ('bob', 'bob@example.com', 'Software Developer');

INSERT INTO projects (name, description, budget, status, created_by) VALUES ('Alpha', 'Core System Migration', 50000.00, 'active', 1);
INSERT INTO projects (name, description, budget, status, created_by) VALUES ('Beta', 'UI Refactoring', 25000.00, 'pending', 1);

INSERT INTO project_tasks (project_id, title, details, assigned_to, due_date, difficulty_level) VALUES (1, 'Database Schema Setup', 'Implement the new schema definitions', 2, CURRENT_TIMESTAMP + INTERVAL '2 days', 5);
INSERT INTO project_tasks (project_id, title, details, assigned_to, due_date, difficulty_level) VALUES (1, 'User Authentication', 'Build the login flow', 2, CURRENT_TIMESTAMP + INTERVAL '5 days', 8);
INSERT INTO project_tasks (project_id, title, details, assigned_to, due_date, difficulty_level) VALUES (2, 'Login Page Styling', 'Update CSS and layout', 2, CURRENT_TIMESTAMP + INTERVAL '7 days', 3);

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN license_key VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN seniority_level INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN icebox BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN peer_reviewed_by INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days INTEGER;
ALTER TABLE project_members ADD COLUMN certifications TEXT[];
ALTER TABLE project_members ADD COLUMN hardware_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;

INSERT INTO user_profiles (username, email) VALUES ('charlie', 'charlie@example.com');
INSERT INTO user_profiles (username, email) VALUES ('david', 'david@example.com');
INSERT INTO user_profiles (username, email) VALUES ('eve', 'eve@example.com');
INSERT INTO projects (name, budget) VALUES ('Gamma', 10000.00);
INSERT INTO projects (name, budget) VALUES ('Delta', 99000.00);
INSERT INTO projects (name, budget) VALUES ('Epsilon', 500.00);
INSERT INTO project_tasks (project_id, title, difficulty_level) VALUES (3, 'Initial Research', 1);
INSERT INTO project_tasks (project_id, title, difficulty_level) VALUES (4, 'Deployment Scripts', 9);
INSERT INTO project_tasks (project_id, title, difficulty_level) VALUES (5, 'Documentation', 2);