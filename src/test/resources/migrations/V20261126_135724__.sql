DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'verified'
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    location VARCHAR(100),
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    title VARCHAR(150) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    complexity_score INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    worker_id INTEGER NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    supervisor_id INTEGER
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@internal.com');
INSERT INTO projects (owner_id, project_name, budget) VALUES (1, 'Alpha Initiative', 50000.00);
INSERT INTO projects (owner_id, project_name, budget) VALUES (1, 'Beta Research', 75000.00);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Requirement Analysis', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'System Design', 80);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Feasibility Study', 120);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Data Collection', 200);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial analysis started.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Review phase pending.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Design document uploaded.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Study in progress.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Waiting for procurement.');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 1, 'Manager');
INSERT INTO project_assignments (task_id, worker_id, efficiency_rating) VALUES (1, 1, 95);
INSERT INTO project_assignments (task_id, worker_id, efficiency_rating) VALUES (2, 1, 90);
INSERT INTO project_assignments (task_id, worker_id, efficiency_rating) VALUES (3, 1, 85);
INSERT INTO project_assignments (task_id, worker_id, efficiency_rating) VALUES (4, 1, 88);
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'System', 'Admin', 'Root access account.');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@internal.com');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (2, 'John', 'Developer', 'Core team member.');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Engineer');
INSERT INTO project_assignments (task_id, worker_id, efficiency_rating) VALUES (1, 2, 92);
INSERT INTO project_assignments (task_id, worker_id, efficiency_rating) VALUES (2, 2, 91);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Frontend Development', 150);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'API Integration', 100);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Testing', 60);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Security Audit', 40);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 2, 'React components drafted.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 2, 'Endpoint testing done.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 2, 'Unit tests passed.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 2, 'No vulnerabilities found.');
INSERT INTO users (username, email) VALUES ('audit_user', 'audit@internal.com');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (3, 'Audrey', 'Auditor', 'Finance compliance officer.');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'Observer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 3, 'Observer');
INSERT INTO project_assignments (task_id, worker_id, efficiency_rating) VALUES (7, 3, 100);
INSERT INTO project_assignments (task_id, worker_id, efficiency_rating) VALUES (8, 3, 98);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 3, 'Audit sign-off provided.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 3, 'Compliance report finalized.');
UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 15 WHERE project_id = 2;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 3;
UPDATE user_profiles SET location = 'Data Center 01' WHERE user_id = 1;
UPDATE user_profiles SET location = 'Dev Workstation' WHERE user_id = 2;
UPDATE user_profiles SET location = 'Compliance Office' WHERE user_id = 3;
UPDATE projects SET category = 'Software' WHERE project_id = 1;
UPDATE projects SET category = 'Scientific' WHERE project_id = 2;
UPDATE project_tasks SET priority_label = 'HIGH' WHERE complexity_score > 5;
UPDATE project_tasks SET priority_label = 'LOW' WHERE complexity_score <= 5;
UPDATE project_assignments SET supervisor_id = 1 WHERE worker_id = 2;
UPDATE project_assignments SET supervisor_id = 1 WHERE worker_id = 3;
UPDATE users SET is_active = TRUE WHERE user_id = 1;
UPDATE users SET is_active = TRUE WHERE user_id = 2;
UPDATE users SET is_active = TRUE WHERE user_id = 3;
UPDATE project_tasks SET is_flagged = TRUE WHERE project_id = 1;
UPDATE project_tasks SET is_flagged = FALSE WHERE project_id = 2;
UPDATE project_members SET role_name = 'Lead Developer' WHERE user_id = 2 AND project_id = 1;
UPDATE task_comments SET is_public = FALSE WHERE user_id = 3;
UPDATE user_profiles SET notification_preference = FALSE WHERE user_id = 3;
UPDATE users SET security_level = 10 WHERE user_id = 1;
UPDATE users SET security_level = 5 WHERE user_id = 2;
UPDATE users SET security_level = 2 WHERE user_id = 3;
COMMIT;