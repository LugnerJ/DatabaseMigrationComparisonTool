DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    bio TEXT,
    birth_date DATE,
    preferences_data TEXT,
    CONSTRAINT fk_user FOREIGN KEY(user_id) REFERENCES users(user_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_title VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY(project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user_member FOREIGN KEY(user_id) REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    details TEXT,
    CONSTRAINT fk_project_task FOREIGN KEY(project_id) REFERENCES projects(project_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_task FOREIGN KEY(task_id) REFERENCES project_tasks(task_id),
    CONSTRAINT fk_user_assign FOREIGN KEY(user_id) REFERENCES users(user_id)
);
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@internal.local');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Alpha Project', CURRENT_DATE, 50000.00);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Initial Database Setup', 10);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Authentication Logic', 9);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'API Endpoint Creation', 8);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Frontend Layout Design', 7);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Unit Test Suite', 6);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Integration Testing', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Security Audit', 10);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Deployment Pipeline', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Documentation Draft', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Feedback Collection', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Bug Triage', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Performance Tuning', 7);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Load Testing', 6);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cache Implementation', 8);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Log Monitoring Setup', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Error Handling Review', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Migration Script', 9);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Role Definition', 7);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Environment Configuration', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'External API Integration', 8);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);