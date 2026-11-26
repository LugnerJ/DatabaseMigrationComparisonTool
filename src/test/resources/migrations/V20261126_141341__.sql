DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS readonly_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    user_metadata TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    details TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
INSERT INTO users (username, email, user_metadata) VALUES ('admin', 'admin@example.com', 'System Administrator');
INSERT INTO users (username, email, user_metadata) VALUES ('dev_lead', 'lead@example.com', 'Development Lead');
INSERT INTO projects (project_name, status, budget) VALUES ('Alpha', 'ACTIVE', 10000.00);
INSERT INTO projects (project_name, status, budget) VALUES ('Beta', 'PLANNED', 50000.50);
INSERT INTO tasks (project_id, title, priority, details) VALUES (1, 'Setup environment', 1, 'Configure local docker');
INSERT INTO tasks (project_id, title, priority, details) VALUES (1, 'Database schema', 2, 'Create primary tables');
INSERT INTO tasks (project_id, title, priority, details) VALUES (2, 'Design API', 1, 'Define endpoints');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Lead');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
INSERT INTO users (username, email) VALUES ('temp_user_01', 'temp1@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_02', 'temp2@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_03', 'temp3@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_04', 'temp4@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_05', 'temp5@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_06', 'temp6@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_07', 'temp7@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_08', 'temp8@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_09', 'temp9@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_10', 'temp10@example.com');
INSERT INTO projects (project_name) VALUES ('Project_01');
INSERT INTO projects (project_name) VALUES ('Project_02');
INSERT INTO projects (project_name) VALUES ('Project_03');
INSERT INTO projects (project_name) VALUES ('Project_04');
INSERT INTO projects (project_name) VALUES ('Project_05');
INSERT INTO projects (project_name) VALUES ('Project_06');
INSERT INTO projects (project_name) VALUES ('Project_07');
INSERT INTO projects (project_name) VALUES ('Project_08');
INSERT INTO projects (project_name) VALUES ('Project_09');
INSERT INTO projects (project_name) VALUES ('Project_10');
INSERT INTO tasks (project_id, title) VALUES (1, 'Task_01');
INSERT INTO tasks (project_id, title) VALUES (1, 'Task_02');
INSERT INTO tasks (project_id, title) VALUES (1, 'Task_03');
INSERT INTO tasks (project_id, title) VALUES (1, 'Task_04');
INSERT INTO tasks (project_id, title) VALUES (1, 'Task_05');
INSERT INTO tasks (project_id, title) VALUES (1, 'Task_06');
INSERT INTO tasks (project_id, title) VALUES (1, 'Task_07');
INSERT INTO tasks (project_id, title) VALUES (1, 'Task_08');
INSERT INTO tasks (project_id, title) VALUES (1, 'Task_09');
INSERT INTO tasks (project_id, title) VALUES (1, 'Task_10');
INSERT INTO project_members (project_id, user_id) VALUES (1, 3);
INSERT INTO project_members (project_id, user_id) VALUES (1, 4);
INSERT INTO project_members (project_id, user_id) VALUES (1, 5);
INSERT INTO project_members (project_id, user_id) VALUES (1, 6);
INSERT INTO project_members (project_id, user_id) VALUES (1, 7);
INSERT INTO project_members (project_id, user_id) VALUES (1, 8);
INSERT INTO project_members (project_id, user_id) VALUES (1, 9);
INSERT INTO project_members (project_id, user_id) VALUES (1, 10);
INSERT INTO project_members (project_id, user_id) VALUES (1, 11);
INSERT INTO project_members (project_id, user_id) VALUES (1, 12);
UPDATE tasks SET actual_hours = 5 WHERE task_id > 0;
UPDATE projects SET status = 'DONE' WHERE project_id > 5;
UPDATE users SET is_active = FALSE WHERE user_id > 8;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(10);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN display_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_members ADD COLUMN can_edit BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN can_delete BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email) VALUES ('extra_user_01', 'extra1@example.com');
INSERT INTO users (username, email) VALUES ('extra_user_02', 'extra2@example.com');
INSERT INTO users (username, email) VALUES ('extra_user_03', 'extra3@example.com');
INSERT INTO users (username, email) VALUES ('extra_user_04', 'extra4@example.com');
INSERT INTO users (username, email) VALUES ('extra_user_05', 'extra5@example.com');
INSERT INTO users (username, email) VALUES ('extra_user_06', 'extra6@example.com');
INSERT INTO users (username, email) VALUES ('extra_user_07', 'extra7@example.com');
INSERT INTO users (username, email) VALUES ('extra_user_08', 'extra8@example.com');
INSERT INTO users (username, email) VALUES ('extra_user_09', 'extra9@example.com');
INSERT INTO users (username, email) VALUES ('extra_user_10', 'extra10@example.com');