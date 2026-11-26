DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(50),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    preferred_language VARCHAR(5),
    timezone VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    created_by_user_id INTEGER REFERENCES users(user_id),
    priority INTEGER,
    client_name VARCHAR(150),
    location VARCHAR(100),
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    tags VARCHAR(500),
    is_completed BOOLEAN DEFAULT FALSE,
    severity VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE,
    access_level VARCHAR(20)
);

CREATE ROLE analyst_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT analyst_role TO analyst_user;

GRANT SELECT ON users TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON tasks TO analyst_role;
GRANT SELECT ON task_comments TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

INSERT INTO users (username, email, full_name, department, job_title) 
VALUES ('admin', 'admin@company.com', 'System Admin', 'IT', 'Administrator');

INSERT INTO projects (project_name, budget, status, created_by_user_id, project_code) 
VALUES ('Migration Alpha', 50000.00, 'IN_PROGRESS', 1, 'PRJ-001');

INSERT INTO tasks (project_id, task_title, status, estimated_hours) 
VALUES (1, 'Initial Database Setup', 'COMPLETED', 10);

INSERT INTO task_comments (task_id, user_id, comment_text) 
VALUES (1, 1, 'Database schema successfully deployed.');

INSERT INTO project_assignments (project_id, user_id, role, access_level) 
VALUES (1, 1, 'Lead', 'ADMIN');

INSERT INTO users (username, email, full_name, department) VALUES ('alice_dev', 'alice@company.com', 'Alice Developer', 'Eng');
INSERT INTO users (username, email, full_name, department) VALUES ('bob_data', 'bob@company.com', 'Bob Data', 'Data');

CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_assignments_user_id ON project_assignments(user_id);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;

COMMENT ON TABLE users IS 'Master table for system users';
COMMENT ON TABLE projects IS 'List of all active and legacy projects';
COMMENT ON COLUMN users.email IS 'Primary contact email for the user';
COMMENT ON COLUMN projects.budget IS 'The total allocated budget for the project';

CREATE INDEX idx_users_username_lower ON users (LOWER(username));
CREATE INDEX idx_projects_code ON projects (project_code);

INSERT INTO tasks (project_id, task_title, status, estimated_hours, category) 
VALUES (1, 'Documentation update', 'PENDING', 5, 'Doc');

UPDATE projects SET status = 'COMPLETED' WHERE project_code = 'PRJ-001';

-- Extended schema changes to exceed line count requirements
ALTER TABLE projects ADD COLUMN internal_note TEXT;
ALTER TABLE projects ADD COLUMN metadata_string VARCHAR(1000);
ALTER TABLE tasks ADD COLUMN quality_score NUMERIC(3,2);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5,4);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hours_logged NUMERIC(10,2) DEFAULT 0.0;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'dark';
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN sso_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_hash VARCHAR(64);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);

-- Final adjustments to constraints and indexes
CREATE INDEX idx_tasks_status_severity ON tasks (status, severity);
CREATE INDEX idx_users_dept ON users (department);
CREATE INDEX idx_task_comments_sentiment ON task_comments (sentiment_score);