DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    bio TEXT,
    location VARCHAR(100),
    website VARCHAR(200),
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150),
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;

INSERT INTO users (user_id, username, email) VALUES (1, 'admin', 'admin@system.local');
INSERT INTO user_profiles (profile_id, user_id, bio) VALUES (1, 1, 'System Administrator');
INSERT INTO projects (project_id, name, owner_id) VALUES (1, 'Initial Migration', 1);

INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to, is_completed) VALUES (1, 1, 'Setup DB', 1, 1, TRUE);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to, is_completed) VALUES (2, 1, 'Configure Roles', 1, 1, TRUE);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to, is_completed) VALUES (3, 1, 'Run Migration', 1, 1, TRUE);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to, is_completed) VALUES (4, 1, 'Validation', 2, 1, FALSE);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to, is_completed) VALUES (5, 1, 'Final Review', 3, 1, FALSE);

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(255);
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE users SET last_updated = CURRENT_TIMESTAMP WHERE user_id = 1;

INSERT INTO users (user_id, username, email) VALUES (2, 'dev_user', 'dev@system.local');
INSERT INTO user_profiles (profile_id, user_id, bio) VALUES (2, 2, 'Developer Profile');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (1, 1, 2, 'Developer');

INSERT INTO projects (project_id, name, owner_id, budget) VALUES (2, 'Secondary Project', 2, 5000.00);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to, is_completed) VALUES (6, 2, 'Design Phase', 1, 2, FALSE);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to, is_completed) VALUES (7, 2, 'Prototype', 2, 2, FALSE);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to, is_completed) VALUES (8, 2, 'Testing', 3, 2, FALSE);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to, is_completed) VALUES (9, 2, 'Deploy', 1, 2, FALSE);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to, is_completed) VALUES (10, 2, 'Cleanup', 4, 2, FALSE);

ALTER TABLE users RENAME COLUMN is_active TO enabled;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;
ALTER TABLE projects RENAME COLUMN budget TO allocated_funds;
ALTER TABLE user_profiles RENAME COLUMN bio TO about_me;

INSERT INTO users (user_id, username, email) VALUES (3, 'manager', 'manager@system.local');
INSERT INTO user_profiles (profile_id, user_id, about_me) VALUES (3, 3, 'Project Manager');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (2, 2, 3, 'Manager');

UPDATE users SET enabled = TRUE WHERE user_id = 3;
UPDATE project_tasks SET task_name = 'Updated Design' WHERE task_id = 6;
UPDATE projects SET allocated_funds = 7500.00 WHERE project_id = 2;

INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, is_completed) VALUES (11, 2, 'Task 11', 1, 3, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, is_completed) VALUES (12, 2, 'Task 12', 2, 3, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, is_completed) VALUES (13, 2, 'Task 13', 3, 3, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, is_completed) VALUES (14, 2, 'Task 14', 4, 3, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, is_completed) VALUES (15, 2, 'Task 15', 5, 3, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, is_completed) VALUES (16, 2, 'Task 16', 1, 3, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, is_completed) VALUES (17, 2, 'Task 17', 2, 3, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, is_completed) VALUES (18, 2, 'Task 18', 3, 3, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, is_completed) VALUES (19, 2, 'Task 19', 4, 3, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, is_completed) VALUES (20, 2, 'Task 20', 5, 3, FALSE);

GRANT ALL PRIVILEGES ON TABLE users TO application_user;
GRANT ALL PRIVILEGES ON TABLE projects TO application_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO application_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;
UPDATE users SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE users SET phone_number = '555-0102' WHERE user_id = 2;
UPDATE users SET phone_number = '555-0103' WHERE user_id = 3;

INSERT INTO user_profiles (profile_id, user_id, about_me) VALUES (4, 1, 'Data integrity sync');
INSERT INTO user_profiles (profile_id, user_id, about_me) VALUES (5, 2, 'API access logs');
INSERT INTO user_profiles (profile_id, user_id, about_me) VALUES (6, 3, 'Security compliance check');

DELETE FROM project_tasks WHERE task_id = 20;
DELETE FROM project_tasks WHERE task_id = 19;
DELETE FROM project_tasks WHERE task_id = 18;

UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE projects SET status = 'in-progress' WHERE project_id = 2;

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN name TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(300);

INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, is_completed) VALUES (21, 2, 'Finalize docs', 1, 1, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, is_completed) VALUES (22, 2, 'Review audit', 2, 1, FALSE);

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
UPDATE projects SET category = 'Engineering' WHERE project_id = 1;
UPDATE projects SET category = 'Marketing' WHERE project_id = 2;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO application_user;