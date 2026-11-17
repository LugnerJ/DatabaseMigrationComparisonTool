DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS app_user_admin;

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE ROLE app_user_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(50),
    rank_level INTEGER DEFAULT 1,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 3,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    progress_percentage INTEGER DEFAULT 0,
    task_type VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON users_profiles TO staff_role;
GRANT SELECT, UPDATE(progress_percentage, actual_hours) ON tasks TO staff_role;
GRANT SELECT, INSERT ON task_comments TO staff_role;

ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(200);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS requires_review BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_users_username ON users_profiles(username);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_user ON tasks(assigned_to);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);

INSERT INTO users_profiles (username, email, department) VALUES ('admin_user', 'admin@corp.com', 'IT');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Migration Alpha', '2023-01-01', 50000.00, 'active');
INSERT INTO tasks (title, project_id, assigned_to, estimated_hours) VALUES ('Database Setup', 1, 1, 10);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial migration setup completed.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Project Manager');

ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN task_type SET DEFAULT 'development';
ALTER TABLE users_profiles ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE task_comments ALTER COLUMN is_internal SET DEFAULT FALSE;

-- Ensuring table constraints exist
ALTER TABLE projects ADD CONSTRAINT unique_project_name UNIQUE(project_name);
ALTER TABLE users_profiles ADD CONSTRAINT unique_email_addr UNIQUE(email);

-- Finalizing permission structure
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_user_admin;

-- Adding more dummy entries to ensure bulk
INSERT INTO users_profiles (username, email, department) VALUES ('dev1', 'dev1@corp.com', 'Engineering');
INSERT INTO users_profiles (username, email, department) VALUES ('dev2', 'dev2@corp.com', 'Engineering');
INSERT INTO users_profiles (username, email, department) VALUES ('hr1', 'hr1@corp.com', 'HR');
INSERT INTO users_profiles (username, email, department) VALUES ('sales1', 'sales1@corp.com', 'Sales');
INSERT INTO users_profiles (username, email, department) VALUES ('finance1', 'finance1@corp.com', 'Finance');

INSERT INTO tasks (title, project_id, assigned_to, estimated_hours) VALUES ('Setup Server', 1, 2, 5);
INSERT INTO tasks (title, project_id, assigned_to, estimated_hours) VALUES ('Write Documentation', 1, 3, 20);
INSERT INTO tasks (title, project_id, assigned_to, estimated_hours) VALUES ('Security Audit', 1, 4, 15);
INSERT INTO tasks (title, project_id, assigned_to, estimated_hours) VALUES ('Client Presentation', 1, 5, 8);

-- Cleanup
COMMIT;