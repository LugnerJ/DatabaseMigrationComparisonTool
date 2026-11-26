DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(50),
    rank_level INTEGER DEFAULT 1,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    owner_id INTEGER REFERENCES users_app(user_id),
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    tags VARCHAR(100)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_app(user_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_app(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_name VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE
);

ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_app ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_app ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE users_app ADD COLUMN security_question VARCHAR(255);
ALTER TABLE users_app ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE users_app ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users_app ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users_app ADD COLUMN temporary_token VARCHAR(100);

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN secondary_contact_email VARCHAR(100);

ALTER TABLE tasks ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE tasks ADD COLUMN verifier_id INTEGER REFERENCES users_app(user_id);
ALTER TABLE tasks ADD COLUMN quality_score NUMERIC(3, 2);
ALTER TABLE tasks ADD COLUMN resource_cost NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN location_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN version_number INTEGER DEFAULT 1;

ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edit_reason VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN sensitivity_mark BOOLEAN DEFAULT FALSE;

GRANT SELECT, INSERT, UPDATE ON users_app TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT USAGE ON SCHEMA public TO project_manager;
GRANT USAGE ON SCHEMA public TO data_analyst;