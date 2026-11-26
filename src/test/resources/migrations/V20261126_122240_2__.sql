DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_user_id INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(100)
);
GRANT SELECT ON system_users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT ALL PRIVILEGES ON TABLE system_users TO service_admin;
GRANT ALL PRIVILEGES ON TABLE user_profiles TO service_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO service_admin;
GRANT ALL PRIVILEGES ON TABLE project_milestones TO service_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO service_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO service_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO service_admin;
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@system.local');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Migration Project', '2023-01-01', 50000.00, 'ACTIVE');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Data Cleanup', '2023-06-01', 12000.50, 'PENDING');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Security Audit', '2023-09-15', 3500.00, 'PLANNED');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Phase 1 Init', '2023-02-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Phase 2 Dev', '2023-04-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (2, 'Initial Scan', '2023-07-01');
INSERT INTO project_tasks (milestone_id, task_name, priority) VALUES (1, 'Setup DB', 1);
INSERT INTO project_tasks (milestone_id, task_name, priority) VALUES (1, 'Create Schema', 1);
INSERT INTO project_tasks (milestone_id, task_name, priority) VALUES (2, 'Write Migrations', 2);
INSERT INTO project_tasks (milestone_id, task_name, priority) VALUES (3, 'Run Index Checks', 3);
INSERT INTO project_tasks (milestone_id, task_name, priority) VALUES (2, 'Integrate APIs', 2);
INSERT INTO project_tasks (milestone_id, task_name, priority) VALUES (3, 'Log Results', 4);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Permissions verified');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Schema looks good');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 1, 'Waiting for sign-off');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 1, 'Manager');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'System', 'Admin', 'Primary database maintainer');
ALTER TABLE system_users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'NORMAL';
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN joined_at DATE DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE system_users ADD COLUMN department VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INTEGER DEFAULT 100;