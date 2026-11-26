DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    preferences_theme VARCHAR(20) DEFAULT 'light'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    budget NUMERIC(20, 2)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'pending'
);
INSERT INTO users (username, email, account_balance) VALUES ('admin_user', 'admin@example.com', 1000.00);
INSERT INTO users (username, email, account_balance) VALUES ('dev_user', 'dev@example.com', 500.00);
INSERT INTO projects (project_name, owner_id, budget) VALUES ('Database Migration Project', 1, 50000.00);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initial Schema Design', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Refine Indices', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Implement Security Policies', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Optimize Queries', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Write Documentation', 5);
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN failed_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN authentication_token VARCHAR(255);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(5, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(5, 2);
ALTER TABLE project_tasks ADD COLUMN task_complexity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN notification_preference VARCHAR(20);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_members_user ON project_members(user_id);
INSERT INTO users (username, email, account_balance) VALUES ('tester_one', 'test1@test.com', 10.00);
INSERT INTO users (username, email, account_balance) VALUES ('tester_two', 'test2@test.com', 20.00);
INSERT INTO users (username, email, account_balance) VALUES ('tester_three', 'test3@test.com', 30.00);
INSERT INTO users (username, email, account_balance) VALUES ('tester_four', 'test4@test.com', 40.00);
INSERT INTO users (username, email, account_balance) VALUES ('tester_five', 'test5@test.com', 50.00);
INSERT INTO users (username, email, account_balance) VALUES ('tester_six', 'test6@test.com', 60.00);
INSERT INTO users (username, email, account_balance) VALUES ('tester_seven', 'test7@test.com', 70.00);
INSERT INTO users (username, email, account_balance) VALUES ('tester_eight', 'test8@test.com', 80.00);
INSERT INTO users (username, email, account_balance) VALUES ('tester_nine', 'test9@test.com', 90.00);
INSERT INTO users (username, email, account_balance) VALUES ('tester_ten', 'test10@test.com', 100.00);
UPDATE users SET is_active = FALSE WHERE username = 'tester_one';
UPDATE users SET is_active = FALSE WHERE username = 'tester_two';
UPDATE projects SET visibility_mode = 'private' WHERE project_id = 1;
UPDATE project_tasks SET status = 'completed' WHERE priority = 1;
UPDATE project_tasks SET status = 'in-progress' WHERE priority = 2;
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'QA');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 5, 'Designer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 6, 'Architect');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 7, 'Support');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 8, 'Analyst');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 9, 'DevOps');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 10, 'Security');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 11, 'Lead');
UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;
UPDATE projects SET category = 'Engineering' WHERE project_id = 1;
UPDATE projects SET version_number = '1.0.0' WHERE project_id = 1;
UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 10.5 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 5.0 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 8.0 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 12.0 WHERE task_id = 4;
UPDATE project_tasks SET estimated_hours = 2.5 WHERE task_id = 5;
UPDATE user_profiles SET timezone = 'UTC' WHERE user_id = 1;
UPDATE user_profiles SET preferred_language = 'en' WHERE user_id = 1;
UPDATE user_profiles SET notification_preference = 'email' WHERE user_id = 1;
UPDATE user_profiles SET timezone = 'EST' WHERE user_id = 2;
UPDATE user_profiles SET preferred_language = 'fr' WHERE user_id = 2;
UPDATE user_profiles SET notification_preference = 'push' WHERE user_id = 2;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO application_user;
ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN created_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE project_members ADD COLUMN last_updated_by VARCHAR(50)