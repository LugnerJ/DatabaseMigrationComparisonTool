DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_worker;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member',
    last_login TIMESTAMP,
    profile_data VARCHAR(1000),
    department VARCHAR(100),
    security_level INTEGER DEFAULT 1,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users_app(user_id),
    status VARCHAR(50),
    priority INTEGER,
    tags VARCHAR(500),
    client_name VARCHAR(255),
    is_public BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users_app(user_id),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    version_id INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users_app(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    complexity INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_urgent BOOLEAN DEFAULT FALSE,
    category VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_app(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500),
    reaction_count INTEGER DEFAULT 0,
    sentiment_score NUMERIC(3, 2),
    edit_count INTEGER DEFAULT 0,
    metadata_info VARCHAR(1000),
    version_label VARCHAR(50),
    ip_address VARCHAR(45),
    device_type VARCHAR(50),
    browser_type VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_description VARCHAR(255),
    assigned_date DATE DEFAULT CURRENT_DATE,
    access_level INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    department_scope VARCHAR(100),
    hourly_rate NUMERIC(12, 2),
    contract_type VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT,
    added_by INTEGER REFERENCES users_app(user_id),
    modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    audit_log_id INTEGER
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users_app TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_admin;

GRANT SELECT ON users_app TO app_user_worker;
GRANT SELECT, UPDATE ON tasks TO app_user_worker;
GRANT SELECT, INSERT ON task_comments TO app_user_worker;

ALTER TABLE users_app ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS sync_id UUID;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS reference_number VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS workflow_step VARCHAR(50);

INSERT INTO users_app (username, email, role) VALUES ('admin_root', 'admin@internal.com', 'admin');
INSERT INTO projects (project_name, manager_id) VALUES ('Core System Migration', 1);

CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_comments_author ON task_comments(author_id);
CREATE INDEX idx_users_username ON users_app(username);

COMMENT ON TABLE users_app IS 'Stores information about application users';
COMMENT ON TABLE projects IS 'Stores project details';
COMMENT ON TABLE tasks IS 'Stores individual tasks linked to projects';

VACUUM ANALYZE users_app;
VACUUM ANALYZE projects;
VACUUM ANALYZE tasks;
VACUUM ANALYZE task_comments;
VACUUM ANALYZE project_assignments;