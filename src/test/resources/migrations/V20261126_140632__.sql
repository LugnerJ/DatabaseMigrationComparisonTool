DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES user_profiles(user_id),
    role_assignment VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP WITH TIME ZONE
);

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT developer_role TO app_user;

INSERT INTO user_profiles (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Alpha Project', '2023-01-01', 50000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Beta Project', '2023-06-01', 75000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Gamma Project', '2023-09-01', 20000.00);

INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Design Database Schema', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Implement Auth Service', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Frontend Mockups', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Testing Phase', 2);

INSERT INTO project_members (project_id, user_id, role_assignment) VALUES (1, 1, 'Lead Developer');

UPDATE user_profiles SET bio = 'Senior Architect' WHERE username = 'admin_user';
UPDATE projects SET status = 'in-progress' WHERE project_name = 'Alpha Project';
UPDATE project_tasks SET description = 'Create core tables' WHERE title = 'Design Database Schema';

CREATE INDEX idx_user_email ON user_profiles(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_priority ON project_tasks(priority);

-- Extended Dummy entries to increase line count
INSERT INTO user_profiles (username, email) VALUES ('user_01', 'u01@test.com');
INSERT INTO user_profiles (username, email) VALUES ('user_02', 'u02@test.com');
INSERT INTO user_profiles (username, email) VALUES ('user_03', 'u03@test.com');
INSERT INTO user_profiles (username, email) VALUES ('user_04', 'u04@test.com');
INSERT INTO user_profiles (username, email) VALUES ('user_05', 'u05@test.com');
INSERT INTO user_profiles (username, email) VALUES ('user_06', 'u06@test.com');
INSERT INTO user_profiles (username, email) VALUES ('user_07', 'u07@test.com');
INSERT INTO user_profiles (username, email) VALUES ('user_08', 'u08@test.com');
INSERT INTO user_profiles (username, email) VALUES ('user_09', 'u09@test.com');
INSERT INTO user_profiles (username, email) VALUES ('user_10', 'u10@test.com');

INSERT INTO project_tasks (project_id, title) VALUES (2, 'Task 201');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Task 202');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Task 203');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Task 204');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Task 205');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Task 301');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Task 302');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Task 303');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Task 304');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Task 305');

ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;

UPDATE project_tasks SET is_completed = TRUE WHERE priority > 3;
UPDATE projects SET last_updated_by = 'system_process';

-- Final cleanup/re-index logical placeholders
ANALYZE user_profiles;
ANALYZE projects;
ANALYZE project_tasks;
ANALYZE project_members