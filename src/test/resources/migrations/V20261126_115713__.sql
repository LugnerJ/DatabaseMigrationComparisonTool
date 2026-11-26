DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITHOUT TIME ZONE,
    department VARCHAR(50),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20),
    priority INTEGER,
    description TEXT,
    created_by INTEGER REFERENCES users(user_id),
    updated_at TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(250) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date DATE,
    status VARCHAR(20),
    complexity_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_blocking BOOLEAN DEFAULT FALSE,
    milestone_name VARCHAR(100)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    visibility_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(50),
    assigned_since DATE,
    weekly_hours_commitment INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON projects TO developer_role;

ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE users ADD COLUMN manager_id INTEGER;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);

ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN jira_ticket_ref VARCHAR(50);
ALTER TABLE tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN deployment_date TIMESTAMP WITHOUT TIME ZONE;

ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN user_agent TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITHOUT TIME ZONE;

ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT[];
ALTER TABLE project_assignments ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN exit_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;

INSERT INTO users (username, email, department, job_title) VALUES ('admin', 'admin@corp.com', 'IT', 'Administrator');
INSERT INTO projects (project_name, start_date, status) VALUES ('Migration Alpha', CURRENT_DATE, 'Active');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Initial Setup', 'Pending');