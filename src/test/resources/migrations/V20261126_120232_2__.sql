DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reporter;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    department VARCHAR(50),
    timezone VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    due_date DATE NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(250) NOT NULL,
    assigned_user_id INTEGER REFERENCES system_users(user_id),
    priority VARCHAR(20),
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;
GRANT SELECT ON projects TO app_reporter;
GRANT SELECT ON project_tasks TO app_reporter;
GRANT SELECT ON project_milestones TO app_reporter;
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Alpha Project', '2023-01-01', 50000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Beta Project', '2023-06-01', 75000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Gamma Project', '2023-09-01', 25000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Delta Project', '2024-01-01', 100000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Epsilon Project', '2024-03-01', 15000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Zeta Project', '2024-05-01', 20000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Eta Project', '2024-07-01', 30000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Theta Project', '2024-09-01', 45000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Iota Project', '2024-11-01', 60000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Kappa Project', '2025-01-01', 80000.00);
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Phase 1 Complete', '2023-03-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Phase 2 Complete', '2023-05-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (2, 'Design Approval', '2023-07-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (2, 'Prototype Build', '2023-10-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (3, 'Initial Setup', '2023-10-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (4, 'Requirement Gathering', '2024-02-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (5, 'Documentation', '2024-04-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (6, 'Stakeholder Sync', '2024-06-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (7, 'Beta Testing', '2024-08-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (8, 'Release Candidate', '2024-10-01');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Setup DB', 'High');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'UI Layout', 'Medium');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'API Integration', 'High');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Auth Modules', 'High');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Refactor CSS', 'Low');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Security Audit', 'High');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (5, 'User Feedback', 'Medium');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (6, 'Data Migration', 'High');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (7, 'Performance Test', 'Medium');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (8, 'Marketing Assets', 'Low');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting now.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Almost there.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Reviewing PR.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Fixing bugs.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Documentation pending.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 1, 'Security check passed.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 1, 'Client requested changes.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 1, 'Mapping completed.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (9, 1, 'Load test scheduled.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (10, 1, 'Assets uploaded.');
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE system_users ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(255);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);
ALTER TABLE task_comments ALTER COLUMN comment_text SET DATA TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN role_name SET DATA TYPE VARCHAR(100);
ALTER TABLE system_users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN start_date SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN task_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE system_users ADD COLUMN authentication_method VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE user_profiles ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE system_users ADD COLUMN lockout_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN internal_only BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ALTER COLUMN lockout_enabled SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN is_archived SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ALTER COLUMN bio SET DATA TYPE TEXT;
ALTER TABLE system_users ALTER COLUMN username SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_milestones ALTER COLUMN title SET DATA TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(600);
ALTER TABLE project_assignments ALTER COLUMN role_name SET DATA TYPE VARCHAR(150)