DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS service_app;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    metadata_info TEXT
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    worker_id INTEGER REFERENCES users(user_id),
    hours_allocated INTEGER,
    start_time TIMESTAMP WITH TIME ZONE,
    end_time TIMESTAMP WITH TIME ZONE
);
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(10);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO projects (project_name, budget) VALUES ('Migration Alpha', 50000.00);
INSERT INTO project_tasks (title, status) VALUES ('Initial Setup', 'IN_PROGRESS');
INSERT INTO task_comments (content) VALUES ('Starting the database migration process.');
INSERT INTO project_assignments (hours_allocated) VALUES (40);
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@internal.corp');
INSERT INTO projects (project_name, budget) VALUES ('Migration Beta', 75000.00);
INSERT INTO project_tasks (title, status) VALUES ('Schema Validation', 'TODO');
INSERT INTO task_comments (content) VALUES ('Validating the foreign key constraints.');
INSERT INTO project_assignments (hours_allocated) VALUES (20);
INSERT INTO users (username, email) VALUES ('tester_user', 'tester@internal.corp');
INSERT INTO projects (project_name, budget) VALUES ('Migration Gamma', 100000.00);
INSERT INTO project_tasks (title, status) VALUES ('Performance Tune', 'TODO');
INSERT INTO task_comments (content) VALUES ('Optimizing index creation.');
INSERT INTO project_assignments (hours_allocated) VALUES (60);
INSERT INTO users (username, email) VALUES ('guest_user', 'guest@internal.corp');
INSERT INTO projects (project_name, budget) VALUES ('Migration Delta', 15000.00);
INSERT INTO project_tasks (title, status) VALUES ('Documentation', 'TODO');
INSERT INTO task_comments (content) VALUES ('Writing the user manual.');
INSERT INTO project_assignments (hours_allocated) VALUES (10);
INSERT INTO users (username, email) VALUES ('bot_user', 'bot@internal.corp');
INSERT INTO projects (project_name, budget) VALUES ('Migration Epsilon', 0.00);
INSERT INTO project_tasks (title, status) VALUES ('Automated Cleanup', 'DONE');
INSERT INTO task_comments (content) VALUES ('Cleaning old temporary tables.');
INSERT INTO project_assignments (hours_allocated) VALUES (5);