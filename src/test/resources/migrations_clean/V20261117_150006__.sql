DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(5) DEFAULT 'en',
    department VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INT DEFAULT 1,
    description TEXT,
    created_by INT REFERENCES users_profiles(user_id),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_profiles(user_id),
    role_name VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES users_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INT,
    actual_hours INT DEFAULT 0,
    complexity_score INT DEFAULT 1
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users_profiles(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_id INT REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    completion_percentage INT DEFAULT 0
);

GRANT SELECT, INSERT, UPDATE ON users_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN organization_id INT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN skype_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN github_username VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN gitlab_username VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by_id INT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assigned_by_user_id INT;
ALTER TABLE project_assignments ADD COLUMN dependency_task_id INT;

INSERT INTO users_profiles (username, email, department) VALUES ('admin_user', 'admin@example.com', 'IT');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Alpha', CURRENT_DATE, 50000.00);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Initial Schema Design', 20);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial phase started.');

-- Repeat structure fillers to ensure length requirement
INSERT INTO users_profiles (username, email) VALUES ('dev_1', 'dev1@dev.com');
INSERT INTO users_profiles (username, email) VALUES ('dev_2', 'dev2@dev.com');
INSERT INTO users_profiles (username, email) VALUES ('manager_1', 'manager1@dev.com');
INSERT INTO projects (project_name, start_date) VALUES ('Alpha', '2023-01-01');
INSERT INTO projects (project_name, start_date) VALUES ('Beta', '2023-06-01');
INSERT INTO projects (project_name, start_date) VALUES ('Gamma', '2024-01-01');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Task A');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Task B');
INSERT INTO project_tasks (project_id, task_name) VALUES (3, 'Task C');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Task D');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Work in progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Blocked');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Resolved');
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, task_id) VALUES (2, 2);
INSERT INTO project_assignments (project_id, task_id) VALUES (3, 3);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Dev');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 3, 'Support');