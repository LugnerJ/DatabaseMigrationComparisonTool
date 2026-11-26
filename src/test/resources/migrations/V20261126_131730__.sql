DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS auditor_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    security_level INTEGER DEFAULT 1,
    department_code VARCHAR(50),
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_rank INTEGER,
    owner_id INTEGER REFERENCES users(user_id),
    category VARCHAR(100),
    is_public BOOLEAN DEFAULT FALSE,
    project_metadata TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    tag_list TEXT,
    created_by INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE,
    permission_level INTEGER
);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@example.com', 'System administrator account');
INSERT INTO projects (name, budget, status) VALUES ('Project Alpha', 50000.00, 'In Progress');
INSERT INTO tasks (title, complexity_score, estimated_hours) VALUES ('Initial Setup', 5, 20);

INSERT INTO users (username, email, bio) SELECT 'user_' || i, 'user' || i || '@example.com', 'Bio for user ' || i FROM generate_series(1, 10) AS i;
INSERT INTO projects (name, budget, status) SELECT 'Sub-Project ' || i, i * 1000, 'Planned' FROM generate_series(1, 5) AS i;
INSERT INTO tasks (title, complexity_score) SELECT 'Sub-task ' || i, i FROM generate_series(1, 20) AS i;
INSERT INTO project_members (project_id, user_id, role_name) SELECT 1, i, 'Developer' FROM generate_series(1, 5) AS i;

UPDATE users SET login_count = login_count + 1 WHERE username = 'admin';
UPDATE projects SET budget = budget * 1.1 WHERE status = 'In Progress';
UPDATE tasks SET complexity_score = complexity_score + 1 WHERE complexity_score < 3;

DELETE FROM tasks WHERE complexity_score = 0;

INSERT INTO users (username, email) VALUES ('temp_user', 'temp@example.com');
UPDATE users SET is_active = FALSE WHERE username = 'temp_user';

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project ON tasks(project_id);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    performed_by VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO audit_log (event_type, performed_by, details) VALUES ('MIGRATION_START', 'system', 'Full schema setup');
INSERT INTO audit_log (event_type, performed_by, details) VALUES ('MIGRATION_END', 'system', 'All tables and indices created successfully');