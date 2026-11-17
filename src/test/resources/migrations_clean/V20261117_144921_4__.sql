DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL UNIQUE REFERENCES users(user_id),
    bio TEXT,
    location VARCHAR(150),
    avatar_url VARCHAR(500),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT NOT NULL REFERENCES users(user_id),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    assignee_id INT REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE user_profiles_profile_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE project_members_member_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO application_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN preferences_theme VARCHAR(20) DEFAULT 'light';
ALTER TABLE users ADD COLUMN preferences_notifications BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN login_attempts INT DEFAULT 0;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN social_twitter VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN social_github VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN social_linkedin VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT REFERENCES project_tasks(task_id);
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO user_profiles (user_id, bio) VALUES (1, 'System Administrator');
INSERT INTO projects (owner_id, name, budget) VALUES (1, 'Core Infrastructure', 50000.00);
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initial Setup', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Database Migration', 'in-progress');
INSERT INTO project_tasks (project_id, title, status, dependency_task_id) VALUES (1, 'Feature Deployment', 'pending', 2);
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE project_tasks SET status = 'completed' WHERE title = 'Initial Setup';
UPDATE projects SET category = 'Engineering' WHERE name = 'Core Infrastructure';
UPDATE user_profiles SET location = 'Remote' WHERE user_id = 1;
UPDATE project_tasks SET estimated_hours = 10 WHERE title = 'Initial Setup';
UPDATE project_tasks SET estimated_hours = 40 WHERE title = 'Database Migration';
UPDATE project_tasks SET estimated_hours = 20 WHERE title = 'Feature Deployment';
UPDATE project_tasks SET actual_hours = 12 WHERE title = 'Initial Setup';
UPDATE projects SET repository_url = 'https://github.com/repo/core' WHERE name = 'Core Infrastructure';
UPDATE users SET preferences_theme = 'dark' WHERE username = 'admin';
ALTER TABLE users RENAME COLUMN preferences_theme TO ui_theme;
ALTER TABLE users RENAME COLUMN preferences_notifications TO email_notifications;
ALTER TABLE projects RENAME COLUMN description TO details;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;
ALTER TABLE user_profiles RENAME COLUMN bio TO profile_description;
INSERT INTO users (username, email) VALUES ('dev1', 'dev1@system.local');
INSERT INTO user_profiles (user_id, profile_description) VALUES (2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
UPDATE users SET login_attempts = 0;
UPDATE project_tasks SET status = 'planned' WHERE status = 'pending';
UPDATE projects SET budget = 55000.00 WHERE name = 'Core Infrastructure';
UPDATE user_profiles SET social_github = 'github.com/dev1' WHERE user_id = 2;
UPDATE user_profiles SET location = 'New York' WHERE user_id = 2;
INSERT INTO users (username, email) VALUES ('guest', 'guest@system.local');
INSERT INTO user_profiles (user_id, profile_description) VALUES (3, 'Guest account');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Viewer');
UPDATE project_tasks SET status = 'in-progress' WHERE task_name = 'Feature Deployment';
UPDATE project_tasks SET actual_hours = 5 WHERE task_name = 'Database Migration';
UPDATE projects SET is_archived = FALSE;
UPDATE users SET account_locked = FALSE;
UPDATE projects SET category = 'Operations' WHERE category = 'Engineering';
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN role SET DEFAULT 'member';
ALTER TABLE user_profiles ALTER COLUMN updated_at SET DEFAULT CURRENT_TIMESTAMP;
UPDATE project_tasks SET priority = 1 WHERE task_name = 'Initial Setup';
UPDATE project_tasks SET priority = 2 WHERE task_name = 'Database Migration';
UPDATE project_tasks SET priority = 3 WHERE task_name = 'Feature Deployment';
UPDATE users SET ui_theme = 'system' WHERE ui_theme = 'dark';
UPDATE user_profiles SET social_linkedin = 'linkedin.com/in/admin' WHERE user_id = 1;
UPDATE projects SET details = 'Infrastructure setup for production.' WHERE name = 'Core Infrastructure';
UPDATE project_tasks SET actual_hours = 0 WHERE actual_hours IS NULL;
UPDATE projects SET budget = budget + 5000 WHERE name = 'Core Infrastructure';
UPDATE users SET email_notifications = TRUE WHERE email_notifications IS NULL;
UPDATE user_profiles SET social_twitter = 'twitter.com/admin' WHERE user_id = 1;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '7 days' WHERE task_name = 'Feature Deployment';
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '1 day' WHERE task_name = 'Database Migration';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE last_login IS NULL;
UPDATE project_members SET role = 'Lead' WHERE user_id = 1;
UPDATE project_members SET role = 'Developer' WHERE user_id = 2;
UPDATE project_members SET role = 'Viewer' WHERE user_id = 3;
ALTER TABLE user_profiles ADD COLUMN user_role VARCHAR(20) DEFAULT 'user';
UPDATE user_profiles SET user_role = 'admin' WHERE user_id = 1;
UPDATE user_profiles SET user_role = 'staff' WHERE user_id = 2;
UPDATE user_profiles SET user_role = 'user' WHERE user_id = 3;
INSERT INTO users (username, email) VALUES ('monitor', 'monitor@system.local');
INSERT INTO user_profiles (user_id, profile_description, user_role) VALUES (4, 'Monitor account', 'staff');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Viewer');
UPDATE projects SET category = 'Core' WHERE name = 'Core Infrastructure';
UPDATE projects SET is_archived = FALSE WHERE is_archived IS NULL;
UPDATE users SET login_attempts = 0 WHERE login_attempts IS NULL;
UPDATE user_profiles SET location = 'Unknown' WHERE location IS NULL;
UPDATE projects SET details = 'Standard Core Setup' WHERE details IS NULL;
UPDATE project_tasks SET status = 'completed' WHERE actual_hours >= estimated_hours;
UPDATE project_tasks SET status = 'in-progress' WHERE actual_hours > 0 AND actual_hours < estimated_hours;
UPDATE project_tasks SET status = 'planned' WHERE actual_hours = 0;
COMMIT;