DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_manager;
DROP USER IF EXISTS app_user_read;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_bio TEXT,
    phone_number VARCHAR(20),
    department_id INTEGER,
    security_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 0,
    client_name VARCHAR(200),
    archived BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER DEFAULT 1,
    tag_list VARCHAR(500)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER DEFAULT 0
);
CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
INSERT INTO users (username, email, profile_bio) VALUES ('admin_root', 'admin@corp.com', 'System Administrator');
INSERT INTO users (username, email, profile_bio) VALUES ('dev_lead', 'lead@corp.com', 'Technical Lead');
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Migration Project Alpha', 1, 50000.00, 'active');
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Database Refactor Beta', 2, 75000.00, 'active');
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score) VALUES (1, 'Schema Creation', 2, 5);
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score) VALUES (1, 'Permission Sets', 1, 3);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial task started');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Working on tables');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Reviewing roles');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Roles configured');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Project Manager');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (1, 2, 40);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (2, 1, 10);
UPDATE users SET is_active = TRUE WHERE username = 'admin_root';
UPDATE projects SET status = 'completed' WHERE project_name = 'Migration Project Alpha' AND budget < 10000;
UPDATE project_tasks SET completion_percentage = 100 WHERE is_completed = TRUE;
UPDATE task_comments SET is_edited = TRUE WHERE content LIKE '%initial%';
UPDATE project_members SET role_name = 'Lead Developer' WHERE role_name = 'Developer';
UPDATE project_assignments SET hours_allocated = hours_allocated + 5 WHERE hours_allocated < 20;
DELETE FROM task_comments WHERE content = 'delete_me';
DELETE FROM project_assignments WHERE hours_allocated = 0;
DELETE FROM users WHERE username = 'temp_user';
DELETE FROM projects WHERE archived = TRUE;
INSERT INTO users (username, email) SELECT 'auto_user_1', 'auto1@corp.com' WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'auto_user_1');
INSERT INTO users (username, email) SELECT 'auto_user_2', 'auto2@corp.com' WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'auto_user_2');
INSERT INTO project_members (project_id, user_id, role_name) SELECT 2, user_id, 'Observer' FROM users WHERE username = 'auto_user_1';
INSERT INTO task_comments (task_id, author_id, content) SELECT 1, user_id, 'Automated comment' FROM users WHERE username = 'auto_user_2';