DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    priority_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    login_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE user_projects (
    project_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_auth(user_id),
    project_title VARCHAR(500) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20) DEFAULT 'PENDING'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES user_projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users_auth(user_id),
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP,
    notes TEXT
);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Development', 10);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Design', 5);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Marketing', 8);
INSERT INTO users_auth (username, email) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO user_projects (user_id, project_title, budget) VALUES (1, 'Alpha Project', 50000.00);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (1, 'Database Migration', 20);
GRANT SELECT, INSERT, UPDATE ON project_categories TO application_user;
GRANT SELECT, INSERT, UPDATE ON users_auth TO application_user;
GRANT SELECT, INSERT, UPDATE ON user_projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
ALTER TABLE user_projects ADD COLUMN IF NOT EXISTS department_code VARCHAR(10);
ALTER TABLE user_projects ADD COLUMN IF NOT EXISTS version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS user_bio TEXT;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS profile_url VARCHAR(1024);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) SELECT 1, 'Task clone ' || i, i * 2 FROM generate_series(1, 20) AS i;
UPDATE user_projects SET status_code = 'ACTIVE' WHERE project_id = 1;
UPDATE project_categories SET priority_level = priority_level + 1 WHERE is_active = TRUE;
UPDATE users_auth SET login_attempts = 0 WHERE login_attempts > 0;
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER,
    details TEXT
);
INSERT INTO audit_logs (event_type, actor_id, details) VALUES ('INITIALIZATION', 1, 'System tables migrated successfully');
ALTER TABLE user_projects ADD COLUMN IF NOT EXISTS internal_ref_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_priority VARCHAR(20) DEFAULT 'MEDIUM';
ALTER TABLE project_categories ADD COLUMN IF NOT EXISTS hex_color_code VARCHAR(7);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
INSERT INTO audit_logs (event_type, actor_id, details) VALUES ('SCHEMA_UPDATE', 1, 'Added metadata fields');
INSERT INTO project_categories (category_name, priority_level, hex_color_code) VALUES ('Operations', 12, '#FF5733');
INSERT INTO project_categories (category_name, priority_level, hex_color_code) VALUES ('Infrastructure', 15, '#33FF57');
INSERT INTO project_categories (category_name, priority_level, hex_color_code) VALUES ('Security', 20, '#3357FF');
UPDATE user_projects SET budget = budget * 1.1 WHERE status_code = 'ACTIVE';
INSERT INTO audit_logs (event_type, actor_id, details) VALUES ('BUDGET_ADJUSTMENT', 1, 'Automated budget increase applied');
ALTER TABLE user_projects ADD COLUMN IF NOT EXISTS kpi_target NUMERIC(10, 4);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(5) DEFAULT 'en';
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS timezone VARCHAR(50) DEFAULT 'UTC';
INSERT INTO audit_logs (event_type, actor_id, details) VALUES ('USER_PREF_UPDATE', 1, 'Added language and timezone columns');
INSERT INTO audit_logs (event_type, actor_id, details) VALUES ('COMPLETION', 1, 'Migration script reached end of file');