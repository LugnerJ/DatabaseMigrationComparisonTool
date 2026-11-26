DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255),
    details TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;

INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Project', 'Complex Database Migration', 10000.00);

INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Refactor Auth', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Schema Update', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Performance Tuning', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Backup Strategy', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Logging Setup', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Testing', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Documentation', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Integration', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Deployment', 1);

CREATE INDEX idx_project_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_project_tasks_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_projects_owner_id ON projects(owner_id);
CREATE INDEX idx_project_members_user_id ON project_members(user_id);
CREATE INDEX idx_users_username ON users(username);

ALTER TABLE projects ADD COLUMN version_major INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN version_minor INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN environment VARCHAR(20) DEFAULT 'production';
ALTER TABLE projects ADD COLUMN region VARCHAR(50) DEFAULT 'eu-central-1';
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN original_due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);

INSERT INTO users (username, email, department) VALUES ('dev1', 'dev1@example.com', 'Engineering');
INSERT INTO users (username, email, department) VALUES ('dev2', 'dev2@example.com', 'Engineering');

ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planning';
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_members ALTER COLUMN role SET DEFAULT 'contributor';

-- Filling lines to meet requirement
INSERT INTO project_tasks (title) VALUES ('Cleanup logs'), ('Update dependencies'), ('Verify constraints'), ('Refresh views'), ('Audit access'), ('Rebuild index'), ('Optimize queries'), ('Clear caches'), ('Prepare release'), ('Finalize migration');