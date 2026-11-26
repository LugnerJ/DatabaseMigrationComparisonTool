DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences JSON,
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'open',
    assigned_to INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    task_metadata JSON
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(20),
    record_id INTEGER,
    changed_by INTEGER REFERENCES users(user_id),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value JSON,
    new_value JSON
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_app;
GRANT SELECT, INSERT ON audit_logs TO service_app;
GRANT SELECT, INSERT ON project_assignments TO service_app;
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System administrator account');
INSERT INTO projects (project_name, description, owner_id) VALUES ('Core Migration', 'Initial database schema migration', 1);
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Finalize migrations', 'in-progress');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'First comment for tracking');
INSERT INTO audit_logs (table_name, operation, record_id, changed_by) VALUES ('tasks', 'INSERT', 1, 1);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Owner');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
INSERT INTO users (username, email, bio) VALUES ('guest_user', 'guest@example.com', 'Regular visitor');
INSERT INTO projects (project_name, description, owner_id) VALUES ('Public Project', 'Open source initiative', 2);
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Setup repo', 'completed');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Setting up the environment');
INSERT INTO audit_logs (table_name, operation, record_id, changed_by) VALUES ('tasks', 'INSERT', 2, 2);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Manager');
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 2);
INSERT INTO users (username, email, bio) VALUES ('dev_user_01', 'dev01@example.com', 'Primary developer');
INSERT INTO projects (project_name, description, owner_id) VALUES ('Internal Tool', 'Reporting dashboard', 3);
INSERT INTO tasks (project_id, title, status) VALUES (3, 'Query optimization', 'open');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Adding indices soon');
INSERT INTO audit_logs (table_name, operation, record_id, changed_by) VALUES ('tasks', 'INSERT', 3, 3);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 3, 'Developer');
INSERT INTO project_assignments (project_id, user_id) VALUES (3, 3);
INSERT INTO users (username, email, bio) VALUES ('dev_user_02', 'dev02@example.com', 'Frontend specialist');
INSERT INTO projects (project_name, description, owner_id) VALUES ('Frontend Redesign', 'Improving user experience', 4);
INSERT INTO tasks (project_id, title, status) VALUES (4, 'Style guide review', 'open');
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 4, 'Checking assets');
INSERT INTO audit_logs (table_name, operation, record_id, changed_by) VALUES ('tasks', 'INSERT', 4, 4);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (4, 4, 'Frontend');
INSERT INTO project_assignments (project_id, user_id) VALUES (4, 4);
INSERT INTO users (username, email, bio) VALUES ('dev_user_03', 'dev03@example.com', 'QA Engineer');
INSERT INTO projects (project_name, description, owner_id) VALUES ('Testing Phase', 'QA testing cycle', 5);
INSERT INTO tasks (project_id, title, status) VALUES (5, 'Run integration tests', 'open');
INSERT INTO task_comments (task_id, user_id, content) VALUES (5, 5, 'Start testing tomorrow');
INSERT INTO audit_logs (table_name, operation, record_id, changed_by) VALUES ('tasks', 'INSERT', 5, 5);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (5, 5, 'QA');
INSERT INTO project_assignments (project_id, user_id) VALUES (5, 5)