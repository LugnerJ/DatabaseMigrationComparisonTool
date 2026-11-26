DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS readonly_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata_info TEXT
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(id),
    full_name VARCHAR(255),
    bio TEXT,
    phone_number VARCHAR(20),
    address TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'open',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (project_id, user_id)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;

GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON users TO readonly_user;
GRANT SELECT ON user_profiles TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON tasks TO readonly_user;
GRANT SELECT ON task_comments TO readonly_user;
GRANT SELECT ON project_assignments TO readonly_user;

ALTER TABLE users ADD COLUMN IF NOT EXISTS nickname VARCHAR(100);
ALTER TABLE users ADD COLUMN IF NOT EXISTS internal_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS estimated_hours NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS actual_hours NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, code, metadata_info) VALUES ('Engineering', 'ENG', 'Core development team');
INSERT INTO departments (name, code, metadata_info) VALUES ('Design', 'DSN', 'Creative and UI team');
INSERT INTO departments (name, code, metadata_info) VALUES ('Marketing', 'MKT', 'Outreach and growth');

INSERT INTO users (username, email, department_id, nickname) VALUES ('admin', 'admin@corp.com', 1, 'root_user');
INSERT INTO users (username, email, department_id, nickname) VALUES ('dev1', 'dev1@corp.com', 1, 'coder');
INSERT INTO users (username, email, department_id, nickname) VALUES ('designer1', 'designer1@corp.com', 2, 'artist');

INSERT INTO projects (name, description, start_date, budget, manager_id, category) VALUES ('Alpha', 'Migration project', '2023-01-01', 50000.00, 1, 'IT');
INSERT INTO projects (name, description, start_date, budget, manager_id, category) VALUES ('Beta', 'Design refresh', '2023-06-01', 25000.00, 1, 'Creative');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (1, 'Schema design', 2, 2, 40.00);
INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (2, 'UI Mockups', 3, 1, 20.00);

INSERT INTO task_comments (task_id, user_id, comment_text, is_public) VALUES (1, 1, 'Looks good', TRUE);
INSERT INTO task_comments (task_id, user_id, comment_text, is_public) VALUES (2, 3, 'Drafting started', FALSE);

INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 3, 'Lead Designer');

-- Final cleanup to demonstrate operation stability
UPDATE users SET status = 'active' WHERE username = 'admin';
UPDATE projects SET status = 'in-progress' WHERE name = 'Alpha';
UPDATE tasks SET actual_hours = 35.5 WHERE title = 'Schema design';
DELETE FROM task_comments WHERE is_public = FALSE AND created_at < NOW() - INTERVAL '1 year';