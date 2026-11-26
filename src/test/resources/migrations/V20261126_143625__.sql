DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(512) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(1024),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50) DEFAULT 'member',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user_member FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    created_by INTEGER NOT NULL,
    CONSTRAINT fk_project_task FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_creator FOREIGN KEY (created_by) REFERENCES application_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_task FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    CONSTRAINT fk_user_comment FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_task_assign FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    CONSTRAINT fk_user_assign FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON application_users, profiles, projects, project_members, tasks, task_comments, project_assignments TO developer_user;
GRANT INSERT, UPDATE ON tasks, task_comments, project_assignments TO developer_user;

INSERT INTO application_users (username, email, password_hash) VALUES ('admin', 'admin@example.com', 'hashed_pass_1');
INSERT INTO application_users (username, email, password_hash) VALUES ('dev1', 'dev1@example.com', 'hashed_pass_2');
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Project', 'Database migration task', 50000.00);
INSERT INTO tasks (project_id, title, created_by) VALUES (1, 'Schema design', 1);
INSERT INTO tasks (project_id, title, created_by) VALUES (1, 'Implement auth', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Design approved');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Pending review');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'admin');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'developer');

ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE application_users ADD COLUMN failed_attempts INTEGER DEFAULT 0;
ALTER TABLE application_users ADD COLUMN locked_until TIMESTAMP WITH TIME ZONE;

INSERT INTO projects (project_name, description, budget) VALUES ('Legacy Migration', 'Migrating legacy data', 15000.00);
INSERT INTO tasks (project_id, title, created_by) VALUES (2, 'Export phase', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 1, 'manager');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Backup initiated');
INSERT INTO projects (project_name, description, budget) VALUES ('Internal Tools', 'UI enhancements', 5000.00);
INSERT INTO tasks (project_id, title, created_by) VALUES (3, 'Redesign header', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Visual update scheduled');
INSERT INTO application_users (username, email, password_hash) VALUES ('manager', 'manager@example.com', 'hashed_pass_3');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 3, 'manager');

ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE profiles ADD COLUMN address TEXT;
ALTER TABLE application_users ADD COLUMN department VARCHAR(100);