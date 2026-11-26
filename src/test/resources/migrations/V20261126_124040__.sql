DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES company_departments(dept_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_title VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    assigned_user_id INTEGER NOT NULL REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO service_manager;
GRANT SELECT, INSERT, UPDATE ON company_departments TO service_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_manager;
GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON company_departments TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50) DEFAULT 'planned';
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO company_departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO company_departments (dept_name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO projects (project_name, start_date, end_date, dept_id) VALUES ('Infrastructure Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Database Setup', 3, '2023-02-01 10:00:00+00');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup started');
INSERT INTO project_assignments (task_id, assigned_user_id) VALUES (1, 1);
INSERT INTO users (username, email) VALUES ('user_one', 'user1@example.com');
INSERT INTO users (username, email) VALUES ('user_two', 'user2@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'John', 'Doe');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Jane', 'Smith');
INSERT INTO projects (project_name, start_date, end_date, dept_id) VALUES ('Website Redesign', '2023-06-01', '2023-09-01', 2);
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (2, 'Design Mockups', 2, '2023-07-01 12:00:00+00');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (2, 3, 'Designer');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'First draft uploaded');
INSERT INTO project_assignments (task_id, assigned_user_id) VALUES (2, 3);
UPDATE users SET login_attempts = 1 WHERE username = 'admin_user';
UPDATE projects SET progress_percentage = 25 WHERE project_name = 'Infrastructure Migration';
UPDATE company_departments SET budget = 550000.00 WHERE dept_name = 'Engineering';
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Database Setup';
UPDATE user_profiles SET bio = 'Senior Systems Administrator' WHERE user_id = 1;
UPDATE user_profiles SET bio = 'Frontend Specialist' WHERE user_id = 3;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 1);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'normal';
ALTER TABLE project_assignments ADD COLUMN note TEXT;
INSERT INTO users (username, email) VALUES ('intern', 'intern@example.com');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 4, 'Intern');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 4, 'Looking into documentation');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Documentation Review', 1, '2023-03-01 09:00:00+00');
UPDATE project_tasks SET estimated_hours = 40.0 WHERE task_name = 'Database Setup';
UPDATE project_tasks SET estimated_hours = 20.0 WHERE task_name = 'Documentation Review';
UPDATE projects SET priority_level = 'high' WHERE project_name = 'Infrastructure Migration';
UPDATE projects SET priority_level = 'medium' WHERE project_name = 'Website Redesign'