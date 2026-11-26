DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50) DEFAULT 'viewer',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);

INSERT INTO users (username, email) VALUES ('admin_root', 'root@example.com');
INSERT INTO projects (owner_id, title, budget) VALUES (1, 'Alpha Project', 100000.00);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Initial Setup', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Migration', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'UI Design', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'API Documentation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Integration Tests', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Security Review', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Performance Audit', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Deployment', 1);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);

INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'John', 'Doe');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'developer');

ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(100)[];

UPDATE projects SET progress_percentage = 10.50 WHERE id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 1;

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT 1, 'Auto-generated Task ' || i, (i % 5) + 1
FROM generate_series(1, 20) AS i;

ALTER TABLE project_tasks ADD COLUMN note TEXT;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

UPDATE project_tasks SET note = 'Critical Path' WHERE priority = 5;
UPDATE project_tasks SET note = 'Low Priority' WHERE priority = 1;

ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE users ADD COLUMN preferences TEXT;

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'manager');

ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

UPDATE project_tasks SET created_at = CURRENT_TIMESTAMP;
UPDATE projects SET created_at = CURRENT_TIMESTAMP;

ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(500);

ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;

VACUUM ANALYZE users;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks;