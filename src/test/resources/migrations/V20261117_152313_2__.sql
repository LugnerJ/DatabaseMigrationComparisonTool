DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_writer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'pending',
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    department_code VARCHAR(10),
    is_archived BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    assigned_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    task_details TEXT,
    status VARCHAR(20) DEFAULT 'todo',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_complexity INTEGER,
    tags VARCHAR(255)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    allocation_percentage INTEGER DEFAULT 100,
    start_period DATE,
    end_period DATE
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON users, projects, project_tasks, task_comments TO app_writer;
INSERT INTO users (username, email, account_status) VALUES ('admin_user', 'admin@sys.local', 'active');
INSERT INTO projects (title, description, budget) VALUES ('Migration Alpha', 'Initial DB Migration', 50000.00);
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Setup Database', 'in_progress');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Migration initialized successfully.');
INSERT INTO users (username, email, account_status) VALUES ('dev_user', 'dev@sys.local', 'active');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'developer');
INSERT INTO project_assignments (user_id, project_id, allocation_percentage) VALUES (2, 1, 50);
INSERT INTO project_tasks (project_id, assigned_to, title) VALUES (1, 2, 'Testing constraints');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Working on constraints now.');
INSERT INTO users (username, email, account_status) VALUES ('manager', 'manager@sys.local', 'active');
INSERT INTO projects (title, description) VALUES ('Phase Two', 'Advanced Analytics');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'manager');
INSERT INTO project_tasks (project_id, assigned_to, title) VALUES (2, 2, 'Data ingestion');
INSERT INTO project_tasks (project_id, assigned_to, title) VALUES (2, 1, 'Security Audit');
INSERT INTO project_assignments (user_id, project_id, allocation_percentage) VALUES (3, 2, 100);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 3, 'Please prioritize ingestion.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (4, 3, 'Audit required by Friday.');
INSERT INTO users (username, email, account_status) VALUES ('support', 'support@sys.local', 'active');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'support');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 4, 'Check logs.');
INSERT INTO projects (title, description) VALUES ('Maintenance', 'Routine updates');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Clean up stale records');
INSERT INTO users (username, email, account_status) VALUES ('observer', 'observer@sys.local', 'active');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 5, 'observer');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (5, 5, 'Looks good.');
INSERT INTO project_assignments (user_id, project_id, allocation_percentage) VALUES (4, 3, 20);
INSERT INTO project_assignments (user_id, project_id, allocation_percentage) VALUES (5, 3, 5);
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Final Review');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (6, 1, 'Approving migration.');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Backup Validation');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (7, 2, 'Backups verify successfully.');
INSERT INTO projects (title, description) VALUES ('System Archival', 'Cleanup project');
INSERT INTO project_tasks (project_id, title) VALUES (4, 'Archiving data');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (8, 3, 'Wait for final signoff.');
INSERT INTO users (username, email, account_status) VALUES ('guest', 'guest@sys.local', 'active');
INSERT INTO project_members (project_id, user_id, role) VALUES (4, 6, 'guest');
INSERT INTO project_assignments (user_id, project_id, allocation_percentage) VALUES (6, 4, 0);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (8, 6, 'Noted.');
INSERT INTO project_tasks (project_id, title) VALUES (4, 'Cleanup directories');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (9, 6, 'Completed.');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10) DEFAULT 'medium';
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;