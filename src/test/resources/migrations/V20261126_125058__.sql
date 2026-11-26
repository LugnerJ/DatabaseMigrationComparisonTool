DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_editor;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences JSON,
    department VARCHAR(100),
    job_title VARCHAR(100),
    phone_number VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    external_ref_id VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    effort_estimate INTEGER,
    actual_hours INTEGER,
    completed_at TIMESTAMP WITH TIME ZONE,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocking_task_id INTEGER,
    version_number INTEGER DEFAULT 1,
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT, INSERT, UPDATE ON projects TO project_editor;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_editor;

INSERT INTO users (username, email, department, job_title) VALUES ('admin', 'admin@corp.com', 'IT', 'Administrator');
INSERT INTO users (username, email, department, job_title) VALUES ('manager', 'mgr@corp.com', 'PMO', 'Manager');

INSERT INTO projects (title, description, budget, status) VALUES ('Migration Project', 'Database schema migration', 50000.00, 'ACTIVE');

INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initial Setup', 'IN_PROGRESS');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'ADMIN');

INSERT INTO users (username, email) SELECT 'bulk_user_' || i, 'user' || i || '@test.com' FROM generate_series(1, 20) AS i;

INSERT INTO project_tasks (project_id, title, status) SELECT 1, 'Subtask ' || i, 'TODO' FROM generate_series(1, 20) AS i;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(1000);
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN language_code VARCHAR(10) DEFAULT 'en';
ALTER TABLE users ADD COLUMN timezone VARCHAR(100) DEFAULT 'UTC';
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE users ADD COLUMN security_answer TEXT;

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(1000);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;

ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'MEDIUM';
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags_list TEXT[];
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN linked_document_id VARCHAR(100);

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_tasks_status ON project_tasks(status);
CREATE INDEX idx_members_user_id ON project_members(user_id);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_tasks_due_date ON project_tasks(due_date);
CREATE INDEX idx_projects_budget ON projects(budget);
CREATE INDEX idx_tasks_assigned_to ON project_tasks(assigned_to);