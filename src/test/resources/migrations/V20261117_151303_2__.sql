DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_read_only_user;
DROP USER IF EXISTS app_admin_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    bio TEXT,
    profile_picture_url VARCHAR(500),
    preferred_language VARCHAR(10),
    time_zone VARCHAR(100),
    theme_preference VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users TO app_read_only_user;
GRANT SELECT ON users_metadata TO app_read_only_user;
GRANT SELECT ON projects TO app_read_only_user;
GRANT SELECT ON project_tasks TO app_read_only_user;
GRANT SELECT ON task_comments TO app_read_only_user;
GRANT SELECT ON project_assignments TO app_read_only_user;

GRANT ALL PRIVILEGES ON TABLE users TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE users_metadata TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin_user;

ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN locked_until TIMESTAMP;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);

INSERT INTO users (username, email, password_hash) VALUES ('admin', 'admin@sys.local', 'hash_1');
INSERT INTO users (username, email, password_hash) VALUES ('user1', 'user1@sys.local', 'hash_2');
INSERT INTO users (username, email, password_hash) VALUES ('user2', 'user2@sys.local', 'hash_3');
INSERT INTO users (username, email, password_hash) VALUES ('user3', 'user3@sys.local', 'hash_4');
INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Project Alpha', 'Main Alpha', 1, 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Setup DB', 1, 2);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Setup API', 2, 3);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Starting work');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Pending requirements');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 3, 'Designer');
INSERT INTO users_metadata (user_id, bio, preferred_language) VALUES (1, 'System Admin', 'en');
INSERT INTO users_metadata (user_id, bio, preferred_language) VALUES (2, 'Lead Dev', 'en');
INSERT INTO users_metadata (user_id, bio, preferred_language) VALUES (3, 'Lead Designer', 'fr');