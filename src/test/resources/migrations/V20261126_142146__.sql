DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;

CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    failed_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE,
    two_fa_enabled BOOLEAN DEFAULT FALSE,
    recovery_code VARCHAR(100),
    preferences_theme VARCHAR(20) DEFAULT 'dark',
    timezone VARCHAR(50) DEFAULT 'UTC',
    phone_number VARCHAR(20),
    role VARCHAR(20) DEFAULT 'user'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    category VARCHAR(50),
    tags TEXT[],
    meta_info TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    version INTEGER DEFAULT 1,
    is_archived BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    access_level VARCHAR(20) DEFAULT 'read',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_leader BOOLEAN DEFAULT FALSE,
    department VARCHAR(50),
    comments TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    title VARCHAR(200) NOT NULL,
    task_details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    complexity_score INTEGER,
    task_type VARCHAR(30),
    priority_level VARCHAR(20),
    attachment_path VARCHAR(255),
    notes TEXT,
    created_by INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN DEFAULT FALSE
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO report_viewer;

ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS salt VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS ip_address VARCHAR(45);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS temp_token VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_log TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_status VARCHAR(20);

INSERT INTO users_auth (username, email, password_hash, role) VALUES ('admin', 'admin@sys.local', 'hashed_val_1', 'admin');
INSERT INTO users_auth (username, email, password_hash, role) VALUES ('manager', 'mgr@sys.local', 'hashed_val_2', 'manager');
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'System Migration', 'Migrating core services', 50000.00);
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Database Refactor', 'Optimizing schemas', 25000.00);
INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 2, 'write');
INSERT INTO project_tasks (project_id, title, task_details, priority_level) VALUES (1, 'Initial Setup', 'Initialize environment', 'high');
INSERT INTO project_tasks (project_id, title, task_details, priority_level) VALUES (1, 'Schema Creation', 'Build tables', 'medium');
INSERT INTO project_tasks (project_id, title, task_details, priority_level) VALUES (2, 'Data Cleaning', 'Format raw logs', 'low');

UPDATE users_auth SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE projects SET status = 'active' WHERE id = 1;
UPDATE project_tasks SET is_completed = TRUE, completion_date = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE project_tasks SET actual_hours = 12.5 WHERE id = 2;

DELETE FROM project_tasks WHERE title = 'Cleanup';

COMMIT;