DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS migration_app_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT TRUE,
    project_status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(100) DEFAULT 'contributor',
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permissions_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_priority INTEGER DEFAULT 0,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    task_notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_app_user;

INSERT INTO users_profiles (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System administrator account');
INSERT INTO projects (owner_id, project_name, description, budget) VALUES (1, 'Alpha Project', 'Initial development phase', 50000.00);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'manager');
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_priority) VALUES (1, 1, 'Initialize Database', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_priority) VALUES (1, 1, 'Setup CI/CD', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_priority) VALUES (1, 1, 'Refactor API', 8);

ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS notification_settings TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;

COMMENT ON TABLE users_profiles IS 'Storage for user identity and profile information';
COMMENT ON TABLE projects IS 'Container for project-specific metadata';
COMMENT ON TABLE project_members IS 'Association table for user access to projects';
COMMENT ON TABLE project_tasks IS 'Detailed task tracking for project management';

INSERT INTO users_profiles (username, email, bio) VALUES ('dev_one', 'dev1@example.com', 'Lead Developer');
INSERT INTO users_profiles (username, email, bio) VALUES ('dev_two', 'dev2@example.com', 'Junior Developer');

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'intern');

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_priority) VALUES (1, 2, 'Write Unit Tests', 9);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_priority) VALUES (1, 3, 'Update Documentation', 2);

UPDATE users_profiles SET account_status = 'verified' WHERE username = 'admin_user';
UPDATE projects SET project_status = 'in_progress' WHERE project_name = 'Alpha Project';

INSERT INTO projects (owner_id, project_name, description, budget) VALUES (2, 'Beta Project', 'Research phase', 12000.00);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'manager');
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_priority) VALUES (2, 2, 'Feasibility Study', 7);

INSERT INTO users_profiles (username, email, bio) VALUES ('manager_user', 'mgr@example.com', 'Project Manager');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 4, 'manager');

UPDATE project_tasks SET completion_percentage = 100 WHERE task_name = 'Initialize Database';
UPDATE project_tasks SET completion_percentage = 50 WHERE task_name = 'Refactor API';

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_priority) VALUES (1, 4, 'Review Requirements', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_priority) VALUES (2, 3, 'Literature Review', 4);

ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS location VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimation_hours INTEGER;

UPDATE users_profiles SET location = 'New York', timezone = 'EST' WHERE username = 'admin_user';
UPDATE projects SET category = 'Software' WHERE project_name = 'Alpha Project';
UPDATE project_tasks SET estimation_hours = 20 WHERE task_name = 'Refactor API';
UPDATE project_tasks SET estimation_hours = 10 WHERE task_name = 'Write Unit Tests';

INSERT INTO users_profiles (username, email, bio) VALUES ('external_con', 'ext@consulting.com', 'External Consultant');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 5, 'contractor');
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_priority) VALUES (2, 5, 'Market Analysis', 8);

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_priority) VALUES (1, 2, 'Integration Tests', 7);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_priority) VALUES (1, 3, 'Bug Fixing', 3);

UPDATE projects SET archived = TRUE WHERE project_name = 'Beta Project';
UPDATE users_profiles SET account_status = 'active' WHERE username = 'dev_one';

INSERT INTO users_profiles (username, email, bio) VALUES ('qa_lead', 'qa@example.com', 'QA Lead');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 6, 'tester');
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_priority) VALUES (1, 6, 'Performance Audit', 9);

UPDATE project_tasks SET completion_percentage = 20 WHERE task_name = 'Performance Audit';
UPDATE project_tasks SET estimation_hours = 40 WHERE task_name = 'Performance Audit';

INSERT INTO project_tasks (project_id, assigned_to, task_name, task_priority) VALUES (1, 4, 'Stakeholder Meeting', 5);
UPDATE project_tasks SET task_notes = 'High importance for Alpha project' WHERE task_name = 'Stakeholder Meeting';

UPDATE projects SET tags = 'cloud, infrastructure' WHERE project_name = 'Alpha Project';
UPDATE projects SET tags = 'research, academic' WHERE project_name = 'Beta Project';

UPDATE users_profiles SET bio = 'Updating user profile info for migration' WHERE username = 'dev_two';
UPDATE users_profiles SET bio = 'Updated info' WHERE username = 'manager_user';

INSERT INTO users_profiles (username, email, bio) VALUES ('sys_monitor', 'monitor@system.com', 'Internal monitor');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_app_user;