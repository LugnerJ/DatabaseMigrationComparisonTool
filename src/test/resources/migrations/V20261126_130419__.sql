DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    bio TEXT
);
CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department VARCHAR(100),
    office_location VARCHAR(100),
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@company.com', 'System administrator');
INSERT INTO users (username, email, bio) VALUES ('dev_user', 'dev@company.com', 'Senior Developer');
INSERT INTO projects (owner_id, title, budget, start_date) VALUES (1, 'Alpha Migration', 50000.00, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Setup DB', 'IN_PROGRESS', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Design Schema', 'DONE', 20);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Write Migrations', 'TODO', 30);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Security Audit', 'TODO', 15);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Documentation', 'TODO', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Performance Test', 'TODO', 10);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'UAT Testing', 'TODO', 20);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Production Rollout', 'TODO', 5);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
INSERT INTO profiles (user_id, first_name, last_name, department) VALUES (1, 'John', 'Doe', 'IT');
INSERT INTO profiles (user_id, first_name, last_name, department) VALUES (2, 'Jane', 'Smith', 'Engineering');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
UPDATE project_tasks SET priority_score = 1 WHERE task_name = 'Setup DB';
UPDATE project_tasks SET priority_score = 2 WHERE task_name = 'Design Schema';
UPDATE project_tasks SET priority_score = 3 WHERE task_name = 'Write Migrations';
UPDATE project_tasks SET priority_score = 4 WHERE task_name = 'Security Audit';
UPDATE project_tasks SET priority_score = 5 WHERE task_name = 'Documentation';
UPDATE project_tasks SET priority_score = 6 WHERE task_name = 'Performance Test';
UPDATE project_tasks SET priority_score = 7 WHERE task_name = 'UAT Testing';
UPDATE project_tasks SET priority_score = 8 WHERE task_name = 'Production Rollout';
UPDATE users SET login_attempts = 0 WHERE username = 'admin_user';
UPDATE users SET login_attempts = 0 WHERE username = 'dev_user';
UPDATE projects SET category = 'Infrastructure' WHERE title = 'Alpha Migration';
INSERT INTO users (username, email, bio) VALUES ('temp_user', 'temp@temp.com', 'Temporary account');
INSERT INTO profiles (user_id, first_name, last_name, department) VALUES (3, 'Temp', 'User', 'Guest');
UPDATE users SET preferred_language = 'en' WHERE username = 'admin_user';
UPDATE users SET preferred_language = 'en' WHERE username = 'dev_user';
UPDATE users SET preferred_language = 'en' WHERE username = 'temp_user';
UPDATE projects SET is_archived = FALSE WHERE title = 'Alpha Migration';
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours, priority_score) VALUES (1, 'Final Cleanup', 'TODO', 2, 9);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours, priority_score) VALUES (1, 'Key Rotation', 'TODO', 1, 10);
UPDATE project_tasks SET status = 'COMPLETED' WHERE task_name = 'Setup DB';
UPDATE project_tasks SET status = 'COMPLETED' WHERE task_name = 'Design Schema';
UPDATE users SET last_ip_address = '127.0.0.1' WHERE username = 'admin_user';
UPDATE users SET last_ip_address = '192.168.1.1' WHERE username = 'dev_user';
UPDATE users SET last_ip_address = '10.0.0.1' WHERE username = 'temp_user';
UPDATE projects SET budget = 55000.00 WHERE title = 'Alpha Migration';
UPDATE profiles SET phone_number = '555-0100' WHERE user_id = 1;
UPDATE profiles SET phone_number = '555-0101' WHERE user_id = 2;
UPDATE profiles SET phone_number = '555-0102' WHERE user_id = 3;
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours, priority_score) VALUES (1, 'Sync Repo', 'IN_PROGRESS', 2, 0);
UPDATE project_tasks SET status = 'COMPLETED' WHERE task_name = 'Sync Repo';
UPDATE users SET bio = 'Updated bio for admin' WHERE username = 'admin_user';
UPDATE users SET bio = 'Updated bio for developer' WHERE username = 'dev_user';
UPDATE users SET bio = 'Updated bio for temp' WHERE username = 'temp_user';
UPDATE projects SET description = 'Migration of legacy systems to Cloud' WHERE title = 'Alpha Migration';
UPDATE project_tasks SET status = 'DONE' WHERE status = 'COMPLETED';
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'Guest');
UPDATE project_tasks SET actual_hours = 10 WHERE task_name = 'Setup DB';
UPDATE project_tasks SET actual_hours = 20 WHERE task_name = 'Design Schema';
UPDATE project_tasks SET actual_hours = 2 WHERE task_name = 'Sync Repo';
UPDATE users SET is_active = FALSE WHERE username = 'temp_user';
UPDATE projects SET category = 'DevOps' WHERE title = 'Alpha Migration';
UPDATE users SET login_attempts = 1 WHERE username = 'admin_user';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_user';
UPDATE project_tasks SET deadline = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE status = 'TODO';
UPDATE projects SET end_date = CURRENT_TIMESTAMP + INTERVAL '30 days' WHERE title = 'Alpha Migration';
UPDATE users SET preferred_language = 'fr' WHERE username = 'dev_user';
UPDATE projects SET priority_level = 1 WHERE title = 'Alpha Migration';
UPDATE profiles SET office_location = 'Building A' WHERE department = 'IT';
UPDATE profiles SET office_location = 'Building B' WHERE department = 'Engineering';
UPDATE profiles SET office_location = 'Building C' WHERE department = 'Guest';
UPDATE users SET login_attempts = 0 WHERE username = 'admin_user';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'temp_user';
UPDATE users SET is_active = TRUE WHERE username = 'temp_user';
UPDATE projects SET description = 'Cloud Migration' WHERE title = 'Alpha Migration';
UPDATE project_tasks SET status = 'IN_PROGRESS' WHERE task_name = 'Write Migrations';
UPDATE project_tasks SET actual_hours = 5 WHERE task_name = 'Write Migrations';
UPDATE users SET bio = 'Finalized bio' WHERE username = 'admin_user';
UPDATE users SET last_ip_address = '127.0.0.1' WHERE username = 'admin_user';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET budget = 60000.00 WHERE title = 'Alpha Migration';
UPDATE projects SET priority_level = 2 WHERE title = 'Alpha Migration';
UPDATE project_tasks SET status = 'DONE' WHERE task_name = 'Write Migrations';
UPDATE project_tasks SET actual_hours = 10 WHERE task_name = 'Security Audit';
UPDATE project_tasks SET status = 'DONE' WHERE task_name = 'Security Audit';
UPDATE projects SET is_archived = TRUE WHERE title = 'Alpha Migration';
UPDATE users SET is_active = FALSE WHERE username = 'temp_user';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_user'