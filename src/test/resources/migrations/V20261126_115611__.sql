DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS application_viewer;
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_type VARCHAR(50) DEFAULT 'standard'
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    preferences_data TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(50),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    assigned_user_id INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    comments TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;
GRANT SELECT ON system_users TO application_viewer;
GRANT SELECT ON user_profiles TO application_viewer;
GRANT SELECT ON projects TO application_viewer;
GRANT SELECT ON project_members TO application_viewer;
GRANT SELECT ON project_tasks TO application_viewer;
GRANT SELECT ON project_assignments TO application_viewer;
ALTER TABLE system_users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN metadata_info TEXT;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN auditor_id INTEGER;
INSERT INTO system_users (username, email, account_type) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO projects (project_name, status, budget) VALUES ('Database Migration Project', 'in-progress', 50000.00);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Schema Design', 40);
INSERT INTO project_assignments (task_id, user_id, completion_percentage) VALUES (1, 1, 10);
INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO projects (project_name, status, budget) VALUES ('Web UI Upgrade', 'pending', 25000.00);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Developer', 'One');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Drafting Components', 80);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Lead');
INSERT INTO project_assignments (task_id, user_id, completion_percentage) VALUES (2, 2, 0);
INSERT INTO system_users (username, email) VALUES ('guest_user', 'guest@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Guest', 'Account');
INSERT INTO projects (project_name, status, budget) VALUES ('Documentation Project', 'archived', 5000.00);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Writing Manuals', 120);
INSERT INTO project_assignments (task_id, user_id, completion_percentage) VALUES (3, 3, 100);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 3, 'Editor');
INSERT INTO system_users (username, email) VALUES ('support_user', 'support@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (4, 'Support', 'Tech');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Security Review', 20);
INSERT INTO project_assignments (task_id, user_id, completion_percentage) VALUES (1, 4, 5);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 4, 'Security Lead');
INSERT INTO system_users (username, email) VALUES ('hr_user', 'hr@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (5, 'Human', 'Resources');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Hiring Staff', 30);
INSERT INTO project_assignments (task_id, user_id, completion_percentage) VALUES (2, 5, 20);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 5, 'Coordinator');